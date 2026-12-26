#!/usr/bin/env bash
set -Eeuo pipefail

output="$PWD/build/ads-game"
mkdir -p "$output"
work=$(mktemp -d "$RUNNER_TEMP/collectioneer-ads.XXXXXX")
cp -a game "$work"
project="$work/game"
android="$project/android"
templates="$HOME/.local/share/godot/export_templates/${GODOT_VERSION}.stable"
sdk="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"

# Install the pinned official Gradle template without changing the normal export preset.
mkdir -p "$android/build"
unzip -q "$templates/android_source.zip" -d "$android/build"
printf '%s\n' "${GODOT_VERSION}.stable" > "$android/.build_version"
touch "$android/build/.gdignore"
chmod +x "$android/build/gradlew"
java_dir="$android/build/src/main/java/com/shippingbox/adsdemo"
install -D -m 644 ci/ads-game/CollectioneerDemoAds.java "$java_dir/CollectioneerDemoAds.java"

manifest="$android/build/src/main/AndroidManifest.xml"
grep -q 'xmlns:tools=' "$manifest"
grep -q '^    <application' "$manifest"
sed -i '
    /^    <application/i\    <uses-permission android:name="com.google.android.gms.permission.AD_ID" tools:node="remove" />
    /^        <profileable/i\        <meta-data android:name="org.godotengine.plugin.v2.CollectioneerDemoAds" android:value="com.shippingbox.adsdemo.CollectioneerDemoAds" />\n        <meta-data android:name="com.yandex.mobile.ads.AUTOMATIC_SDK_INITIALIZATION" android:value="false" />
' "$manifest"
cat >> "$android/build/build.gradle" <<'GRADLE'

repositories {
    maven {
        url = uri("https://ads.maven.yandex.net/")
        content {
            includeGroup("com.yandex.android")
            includeGroupAndSubgroups("com.yandex.ads")
        }
    }
}

dependencies {
    implementation 'com.yandex.android:mobileads:8.8.1'
}
GRADLE

package="com.shippingbox.adsdemo.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
label="Ads preview ${GITHUB_RUN_NUMBER} · ${GITHUB_SHA:0:7}"
sed -i -e 's|^gradle_build/use_gradle_build=false|gradle_build/use_gradle_build=true|' \
    -e "s|^package/unique_name=.*|package/unique_name=\"$package\"|" \
    -e 's|^architectures/x86_64=false|architectures/x86_64=true|' "$project/export_presets.cfg"
grep -Fxq 'gradle_build/use_gradle_build=true' "$project/export_presets.cfg"
sed -i -e "s|^config/name=.*|config/name=\"Собери ящик · $label\"|" \
    -e "s|^config/version=.*|config/version=\"$label\"|" "$project/project.godot"

run_godot() {
    local log=$1
    shift
    if ! godot --headless --path "$project" "$@" > "$output/$log" 2>&1 ||
        grep -Eq '^[[:space:]]*(SCRIPT ERROR|ERROR):' "$output/$log"; then
        cat "$output/$log" >&2
        return 1
    fi
    tail -n 8 "$output/$log"
}
run_godot import.log --editor --import --quit
for test in smoke_test order_dock_test packing_warehouse_test session_checkpoint_test order_demo_ad_test; do
    run_godot "$test.log" --fixed-fps 60 --script "res://tests/$test.gd"
done
apk="$output/collectioneer-ads-debug.apk"
run_godot export.log --export-debug Android "$apk"

tools="$sdk/build-tools/36.1.0"
"$tools/aapt2" dump badging "$apk" > "$output/badging.txt"
"$tools/aapt2" dump permissions "$apk" > "$output/permissions.txt"
"$tools/apksigner" verify --print-certs "$apk" > "$output/signature.txt"
"$sdk/cmdline-tools/latest/bin/apkanalyzer" manifest print "$apk" > "$output/manifest.xml"
grep -F "package: name='$package'" "$output/badging.txt"
grep -F "application-label:'Собери ящик · $label'" "$output/badging.txt"
python3 - "$output/manifest.xml" <<'PY'
import sys
import xml.etree.ElementTree as ET

root = ET.parse(sys.argv[1]).getroot()
a = "{http://schemas.android.com/apk/res/android}"
permissions = {node.get(a + "name") for node in root.findall("uses-permission")}
assert "com.google.android.gms.permission.AD_ID" not in permissions, permissions
assert {"android.permission.INTERNET", "android.permission.ACCESS_NETWORK_STATE"} <= permissions
app = root.find("application")
metadata = {node.get(a + "name"): node.get(a + "value") for node in app.findall("meta-data")}
assert metadata.get("org.godotengine.plugin.v2.CollectioneerDemoAds") == "com.shippingbox.adsdemo.CollectioneerDemoAds"
assert metadata.get("com.yandex.mobile.ads.AUTOMATIC_SDK_INITIALIZATION") == "false"
PY
unzip -Z1 "$apk" > "$output/apk-files.txt"
for abi in arm64-v8a x86_64; do
    grep -Fx "lib/$abi/libgodot_android.so" "$output/apk-files.txt"
done
sha256sum "$apk" > "$output/collectioneer-ads-debug.apk.sha256"
{
    echo "ADS_GAME_PACKAGE=$package"
    echo "ADS_GAME_APK=$apk"
    echo "ADS_GAME_OUTPUT=$output"
    echo "ADS_GAME_PROJECT=$project"
    echo "ADS_GAME_LABEL=$label"
} >> "$GITHUB_ENV"
