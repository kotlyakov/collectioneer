#!/usr/bin/env bash
set -euo pipefail

apk=$(find ci/ads-spike/build/outputs/apk/debug -name '*.apk' -print -quit)
package="com.shippingbox.adspike.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
adb logcat -c
trap 'adb logcat -d > ads-report/offline-logcat.txt || true' EXIT
adb install --no-incremental "$apk"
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
tap_request() {
    adb shell uiautomator dump /sdcard/ads-spike-window.xml
    adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/request-window.xml
    local point
    point=$(python3 - ads-report/request-window.xml <<'PY'
import re
import sys
import xml.etree.ElementTree as ET

for node in ET.parse(sys.argv[1]).iter("node"):
    if node.get("text") == "Request demo ad" and node.get("enabled") == "true":
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", node.attrib["bounds"]))
        print((x1 + x2) // 2, (y1 + y2) // 2)
        break
else:
    sys.exit("Demo request button not available")
PY
)
    adb shell input tap $point
}

wait_result() {
    local pattern=$1 report=$2
    local probe_pid
    probe_pid=$(adb shell pidof -s "$package" | tr -d '\r')
    [[ "$probe_pid" =~ ^[0-9]+$ ]]
    for ((attempt=0; attempt<12; attempt++)); do
        adb logcat -d --pid="$probe_pid" -s CollectioneerAdsProbe > "$report"
        if grep -Eq "$pattern" "$report"; then return; fi
        sleep 1
    done
    return 1
}

tap_request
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
tap_request
wait_result 'RESULT timeout$' ads-report/timeout-result.txt
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/timeout-window.xml
grep -F 'Skipped: timeout' ads-report/timeout-window.xml

adb shell am force-stop "$package"
adb shell am start -W -n "$component"
tap_request
wait_result 'DEMO_REQUEST$' ads-report/demo-result.txt
wait_result '(DEMO_SHOWN|RESULT (load-failed|show-failed|timeout))$' ads-report/demo-result.txt
if grep -q 'DEMO_SHOWN$' ads-report/demo-result.txt; then
    close_point=
    for ((attempt=0; attempt<7; attempt++)); do
        adb shell dumpsys window > ads-report/demo-focus.txt
        if ! grep -Eq 'mCurrentFocus=.*com\.yandex\.mobile\.ads\.common\.AdActivity' ads-report/demo-focus.txt; then
            sleep 1
            continue
        fi
        if ! timeout 8 adb shell uiautomator dump /sdcard/ads-spike-window.xml; then continue; fi
        adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/demo-ad-window.xml
        close_point=$(python3 - "$package" ads-report/demo-ad-window.xml <<'PY'
import re
import sys
import xml.etree.ElementTree as ET

for node in ET.parse(sys.argv[2]).iter("node"):
    if node.get("package") != sys.argv[1] or node.get("enabled") != "true":
        continue
    label = (node.get("content-desc") or node.get("text") or "").strip().lower()
    resource = node.get("resource-id", "").rsplit("/", 1)[-1]
    if resource == "monetization_ads_close" or label in {
        "close", "close ad", "закрыть", "закрыть рекламу",
    }:
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", node.attrib["bounds"]))
        if x1 < x2 and y1 < y2:
            print((x1 + x2) // 2, (y1 + y2) // 2)
            break
PY
)
        if [[ -n "$close_point" ]]; then break; fi
        sleep 1
    done
    adb exec-out screencap -p > ads-report/demo-shown.png
    [[ -n "$close_point" ]] || { echo "Demo ad close control not found" >&2; exit 1; }
    adb shell input tap $close_point
    wait_result 'RESULT dismissed$' ads-report/demo-result.txt
fi
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/demo-window.xml
python3 - ads-report/demo-window.xml <<'PY'
import sys
import xml.etree.ElementTree as ET

window = ET.parse(sys.argv[1])
assert any(n.get("text") == "Request demo ad" and n.get("enabled") == "true"
           for n in window.iter("node")), "Demo request button did not recover"
PY
