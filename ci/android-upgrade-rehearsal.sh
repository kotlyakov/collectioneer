#!/usr/bin/env bash
set -euo pipefail

output="$PWD/build/upgrade"
package="com.shippingbox.upgrade.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
mkdir -p "$output"

build_apks() {
    local project sdk tools version label apk
    project=$(mktemp -d "$RUNNER_TEMP/collectioneer-upgrade.XXXXXX")
    cp -a game/. "$project/"
    sdk="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
    tools="$sdk/build-tools/36.1.0"

    run_godot() {
        local log=$1
        shift
        if ! godot --headless --path "$project" "$@" > "$output/$log" 2>&1 ||
            grep -Eq '^[[:space:]]*(SCRIPT ERROR|ERROR):' "$output/$log"; then
            cat "$output/$log" >&2
            return 1
        fi
    }

    run_godot import.log --editor --import --quit
    run_godot smoke-test.log --fixed-fps 60 --script res://tests/smoke_test.gd
    run_godot checkpoint-test.log --fixed-fps 60 --script res://tests/session_checkpoint_test.gd

    sed -i -e "s|^package/unique_name=.*|package/unique_name=\"$package\"|" \
        -e 's|^architectures/x86_64=false|architectures/x86_64=true|' "$project/export_presets.cfg"
    for version in 1 2; do
        label="Up ${GITHUB_RUN_NUMBER}v$version · ${GITHUB_SHA:0:7}"
        sed -i "s|^version/code=.*|version/code=$version|" "$project/export_presets.cfg"
        sed -i -e "s|^config/name=.*|config/name=\"Собери ящик · $label\"|" \
            -e "s|^config/version=.*|config/version=\"$label\"|" "$project/project.godot"
        apk="$output/version-$version.apk"
        run_godot "export-$version.log" --export-debug Android "$apk"
        "$tools/aapt2" dump badging "$apk" > "$output/badging-$version.txt" 2> "$output/aapt-$version.log"
        "$tools/aapt2" dump permissions "$apk" > "$output/permissions-$version.txt"
        grep -F "package: name='$package' versionCode='$version' versionName='$label'" "$output/badging-$version.txt"
        grep -F "application-label:'Собери ящик · $label'" "$output/badging-$version.txt"
        "$tools/apksigner" verify --print-certs "$apk" > "$output/signature-$version.txt"
        grep -E '^Signer #1 certificate SHA-256 digest: [0-9a-f]{64}$' "$output/signature-$version.txt" > "$output/certificate-$version.txt"
        unzip -Z1 "$apk" > "$output/apk-files-$version.txt"
        grep -Fxq 'lib/arm64-v8a/libgodot_android.so' "$output/apk-files-$version.txt"
        grep -Fxq 'lib/x86_64/libgodot_android.so' "$output/apk-files-$version.txt"
        sha256sum "$apk" >> "$output/checksums.txt"
    done
    cmp "$output/certificate-1.txt" "$output/certificate-2.txt"
    printf 'UPGRADE_PROJECT=%s\n' "$project" >> "$GITHUB_ENV"
}

smoke() {
    project="${UPGRADE_PROJECT:?}"
    local launcher item_type pick_x pick_y drop_x drop_y second_x second_y second_type
    install_version=1
    trap 'adb logcat -d > "$output/android-$install_version.log" || true' EXIT

    wait_log() {
        local marker=$1
        for ((attempt=0; attempt<35; attempt++)); do
            adb logcat -d > "$output/android-$install_version.log"
            if grep -Fq "$marker" "$output/android-$install_version.log"; then return; fi
            sleep 1
        done
        printf 'Missing Android marker: %s\n' "$marker" >&2
        return 1
    }

    wait_frame() {
        local screen=$1 file=$2
        shift 2
        for ((attempt=0; attempt<35; attempt++)); do
            adb exec-out screencap -p > "$file"
            if /usr/bin/python3 ci/frame_ready.py "$screen" "$file" "$@"; then return; fi
            sleep 1
        done
        printf 'Screen did not appear: %s (%s)\n' "$screen" "$file" >&2
        return 1
    }

    installed_code() {
        adb shell dumpsys package "$package" | tr -d '\r' > "$output/installed-$1.txt"
        grep -Eq "^[[:space:]]+versionCode=$1([[:space:]]|$)" "$output/installed-$1.txt"
    }

    pull_checkpoint() {
        adb shell -T "run-as $package cat files/room-checkpoint.dat" > "$1"
    }

    check_checkpoint() {
        godot --headless --path "$project" --script res://tests/android_cancel_checkpoint.gd -- "$@"
    }

    cold_launch() {
        adb logcat -c
        adb shell am start -W -n "$launcher" | tee "$output/launch-$install_version.txt"
        grep -Eq '^LaunchState: COLD[[:space:]]*$' "$output/launch-$install_version.txt"
        wait_frame menu "$output/menu-$install_version.png"
    }

    godot --headless --path "$project" --fixed-fps 60 --script res://tests/android_drop_fixture.gd > "$output/fixture.txt"
    read -r _ pick_x pick_y drop_x drop_y item_type <<< "$(grep '^ANDROID_DROP ' "$output/fixture.txt")"

    adb shell wm size 960x540
    adb shell wm density 160
    adb shell input keyevent 82
    adb shell settings put secure immersive_mode_confirmations confirmed
    [[ -z "$(adb shell pm path "$package" | tr -d '\r')" ]]
    adb install --no-incremental "$output/version-1.apk" | tee "$output/install-1.txt"
    grep -Fxq Success "$output/install-1.txt"
    installed_code 1
    adb shell am force-stop com.android.sdksetup
    adb shell cmd connectivity airplane-mode enable
    adb shell svc wifi disable
    adb shell svc data disable
    for ((attempt=0; attempt<15; attempt++)); do
        adb shell dumpsys connectivity > "$output/offline-network.txt"
        if grep -Eq '^Active default network: none[[:space:]]*$' "$output/offline-network.txt"; then break; fi
        sleep 1
    done
    grep -Eq '^Active default network: none[[:space:]]*$' "$output/offline-network.txt"
    launcher=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$package" | tr -d '\r' | tail -n 1)
    [[ "$launcher" == "$package/"* ]]

    cold_launch
    wait_log 'COLLECTIONEER_START_MENU_READY 0'
    adb shell input tap 480 328
    wait_log 'COLLECTIONEER_PACKING_READY 1000'
    wait_frame tutorial "$output/tutorial.png"
    adb shell input tap 480 156
    wait_log 'COLLECTIONEER_TUTORIAL_DISMISSED drag'
    wait_frame room "$output/fresh-room.png"
    adb shell input swipe "$pick_x" "$pick_y" "$drop_x" "$drop_y" 1000
    wait_log "COLLECTIONEER_ITEM_PACKED 1 $item_type"
    [[ $(grep -Fc 'COLLECTIONEER_ITEM_PACKED ' "$output/android-1.log") -eq 1 ]]
    # Dismiss lessons triggered by the first real item so they cannot cover the carousel.
    for lesson in pile zoom; do
        wait_log "COLLECTIONEER_TUTORIAL_SHOWN $lesson"
        wait_frame tutorial "$output/tutorial-$lesson.png"
        adb shell input tap 480 156
        wait_log "COLLECTIONEER_TUTORIAL_DISMISSED $lesson"
    done
    adb shell input swipe 500 450 390 450 600
    wait_log 'COLLECTIONEER_CAROUSEL_CHANGED 2'
    wait_frame order_labels "$output/before-update.png" 180 504 828
    adb shell input keyevent KEYCODE_HOME
    for ((attempt=0; attempt<15; attempt++)); do
        if pull_checkpoint "$output/before-update.dat" &&
            check_checkpoint "$output/before-update.dat" 1 2 > "$output/checkpoint-before.log" 2>&1; then
            break
        fi
        sleep 1
    done
    adb shell am force-stop "$package"
    adb logcat -d > "$output/android-1.log"
    pull_checkpoint "$output/before-update.dat"
    check_checkpoint "$output/before-update.dat" 1 2 | tee "$output/checkpoint-before.log"

    install_version=2
    adb install -r --no-incremental "$output/version-2.apk" | tee "$output/install-2.txt"
    grep -Fxq Success "$output/install-2.txt"
    installed_code 2
    pull_checkpoint "$output/after-update.dat"
    cmp "$output/before-update.dat" "$output/after-update.dat"
    cold_launch
    wait_log 'COLLECTIONEER_START_MENU_READY 1'
    adb shell input tap 480 270
    wait_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
    wait_log 'COLLECTIONEER_CAROUSEL_CHANGED 2'
    wait_frame order_labels "$output/after-update.png" 180 504 828
    if grep -Fq 'COLLECTIONEER_ITEM_PACKED ' "$output/android-2.log"; then
        echo 'Restoring the upgraded save recorded a duplicate delivery' >&2
        return 1
    fi

    godot --headless --path "$project" --fixed-fps 60 --script res://tests/android_drop_fixture.gd -- "$output/after-update.dat" --next-delivery > "$output/next-fixture.txt"
    read -r _ second_x second_y second_type <<< "$(grep '^ANDROID_NEXT_DELIVERY ' "$output/next-fixture.txt")"
    [[ "$second_type" != "$item_type" ]]
    adb shell input swipe 500 450 610 450 600
    wait_frame room "$output/returned-to-first.png"
    adb shell input swipe "$second_x" "$second_y" "$drop_x" "$drop_y" 1000
    wait_log "COLLECTIONEER_ITEM_PACKED 1 $second_type"
    [[ $(grep -Fc 'COLLECTIONEER_ITEM_PACKED ' "$output/android-2.log") -eq 1 ]]
    pull_checkpoint "$output/after-second-delivery.dat"
    check_checkpoint "$output/after-second-delivery.dat" 2 | tee "$output/checkpoint-after.log"
    adb shell dumpsys connectivity > "$output/offline-after-update.txt"
    grep -Eq '^Active default network: none[[:space:]]*$' "$output/offline-after-update.txt"
    wait_frame room "$output/after-second-delivery.png"
    printf 'PASS: signed test upgrade retained the checkpoint and accepted the next real delivery\n' | tee "$output/result.txt"
}

case "$1" in
    build) build_apks ;;
    smoke) smoke ;;
    *) exit 2 ;;
esac
