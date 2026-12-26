#!/usr/bin/env bash
set -euo pipefail

apk=$(find ci/ads-spike/build/outputs/apk/debug -name '*.apk' -print -quit)
package="com.shippingbox.adspike.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
adb logcat -c
trap 'adb logcat -d > ads-report/offline-logcat.txt || true' EXIT
adb install --no-incremental "$apk"
adb shell wm size 1080x1920
adb shell wm density 420
{ adb shell wm size; adb shell wm density; } > ads-report/display.txt
component="$package/com.shippingbox.adspike.MainActivity"
# The emulator's first-boot setup can turn Wi-Fi back on after boot_completed.
adb shell am force-stop com.android.sdksetup
adb shell cmd connectivity airplane-mode enable
adb shell svc wifi disable
adb shell svc data disable

check_offline() {
    local report=$1
    adb shell dumpsys connectivity > "$report"
    [[ "$(adb shell settings get global airplane_mode_on | tr -d '\r')" == 1 ]] &&
        [[ "$(adb shell settings get global wifi_on | tr -d '\r')" == 0 ]] &&
        grep -Eq '^[[:space:]]*Active default network: none[[:space:]]*$' "$report"
}

for ((attempt=0; attempt<15; attempt++)); do
    if check_offline ads-report/network-before.txt; then break; fi
    sleep 1
done
check_offline ads-report/network-before.txt
adb shell am start -W -n "$component" | tee ads-report/launch.txt
grep -Eq '^LaunchState: COLD[[:space:]]*$' ads-report/launch.txt
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/offline-window.xml
grep -F 'Offline probe ready' ads-report/offline-window.xml
adb exec-out screencap -p > ads-report/offline-screen.png
python3 - ads-report/offline-screen.png <<'PY'
import struct
import sys

with open(sys.argv[1], "rb") as frame:
    header = frame.read(24)
assert header.startswith(b"\x89PNG\r\n\x1a\n"), "Expected an Android PNG screenshot"
width, height = struct.unpack(">II", header[16:24])
assert width > height, f"Expected landscape frame, got {width}x{height}"
print(f"Landscape frame: {width}x{height}")
PY
tap_button() {
    adb shell uiautomator dump /sdcard/ads-spike-window.xml
    adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/request-window.xml
    local point
    point=$(python3 - ads-report/request-window.xml "$1" <<'PY'
import re
import sys
import xml.etree.ElementTree as ET

for node in ET.parse(sys.argv[1]).iter("node"):
    if node.get("text") == sys.argv[2] and node.get("enabled") == "true":
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", node.attrib["bounds"]))
        print((x1 + x2) // 2, (y1 + y2) // 2)
        break
else:
    sys.exit(f"Button unavailable: {sys.argv[2]}")
PY
)
    adb shell input tap $point
}

wait_result() {
    local pattern=$1 report=$2 expected_count=${3:-1}
    local probe_pid
    probe_pid=$(adb shell pidof -s "$package" | tr -d '\r')
    [[ "$probe_pid" =~ ^[0-9]+$ ]]
    for ((attempt=0; attempt<12; attempt++)); do
        adb logcat -d --pid="$probe_pid" -s CollectioneerAdsProbe > "$report"
        if [[ "$(grep -Ec "$pattern" "$report" || true)" -ge "$expected_count" ]]; then return; fi
        sleep 1
    done
    return 1
}

tap_button 'Request demo ad'
wait_result 'RESULT offline$' ads-report/offline-result.txt
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/offline-result-window.xml
grep -F 'Skipped: offline' ads-report/offline-result-window.xml
check_offline ads-report/network-after.txt
adb logcat -d -s YandexAds > ads-report/sdk-log.txt
if grep -Fi 'initialized successfully' ads-report/sdk-log.txt; then
    exit 1
fi

adb shell cmd connectivity airplane-mode disable
adb shell svc wifi enable
for ((attempt=0; attempt<30; attempt++)); do
    adb shell dumpsys connectivity > ads-report/network-online.txt
    if grep -Eq 'Active default network: [0-9]+' ads-report/network-online.txt; then break; fi
    sleep 1
done
grep -E 'Active default network: [0-9]+' ads-report/network-online.txt
adb shell am force-stop "$package"
adb shell am start -W -n "$component" --ez forceTimeout true
tap_button 'Request demo ad'
wait_result 'RESULT timeout$' ads-report/timeout-result.txt
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/timeout-window.xml
grep -F 'Skipped: timeout' ads-report/timeout-window.xml

adb shell am force-stop "$package"
adb shell am start -W -n "$component"
tap_button 'Request demo ad'
wait_result 'DEMO_REQUEST$' ads-report/demo-result.txt
wait_result 'DEMO_IMPRESSION$' ads-report/demo-result.txt
capture_banner() {
    local prefix=$1
    adb exec-out screencap -p > "ads-report/$prefix-impression.png"
    adb shell uiautomator dump /sdcard/ads-spike-window.xml
    adb exec-out cat /sdcard/ads-spike-window.xml > "ads-report/$prefix-ad-window.xml"
    for ((attempt=0; attempt<8; attempt++)); do
        adb exec-out screencap -p > "ads-report/$prefix-shown.png"
        if /usr/bin/python3 ci/ads-spike/check-banner-frame.py \
            "ads-report/$prefix-shown.png" "ads-report/$prefix-ad-window.xml"; then
            return
        fi
        sleep 1
    done
    echo "Demo reported an impression but the creative was not visible" >&2
    return 1
}
capture_banner demo

demo_pid=$(adb shell pidof -s "$package" | tr -d '\r')
adb shell input keyevent KEYCODE_HOME
wait_result 'RESULT background$' ads-report/demo-result.txt
adb shell am start -W -n "$component" | tee ads-report/resume-launch.txt
[[ "$(adb shell pidof -s "$package" | tr -d '\r')" == "$demo_pid" ]]
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/resumed-window.xml
adb exec-out screencap -p > ads-report/resumed.png
grep -Fq 'text="Skipped: background"' ads-report/resumed-window.xml
if grep -Eq 'class="android\.webkit\.WebView"|text="Continue"' ads-report/resumed-window.xml; then
    echo "The old banner or its button survived backgrounding" >&2
    exit 1
fi

tap_button 'Request demo ad'
wait_result 'DEMO_REQUEST$' ads-report/demo-result.txt 2
wait_result 'DEMO_IMPRESSION$' ads-report/demo-result.txt 2
capture_banner repeated
tap_button 'Continue'
wait_result 'RESULT dismissed$' ads-report/demo-result.txt
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/demo-window.xml
adb exec-out screencap -p > ads-report/demo-dismissed.png
python3 - ads-report/demo-window.xml <<'PY'
import sys
import xml.etree.ElementTree as ET

window = ET.parse(sys.argv[1])
assert any(n.get("text") == "Request demo ad" and n.get("enabled") == "true"
           for n in window.iter("node")), "Demo request button did not recover"
assert any(n.get("text") == "Demo closed" for n in window.iter("node"))
assert not any(n.get("text") == "Continue" for n in window.iter("node"))
PY
