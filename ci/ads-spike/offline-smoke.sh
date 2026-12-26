#!/usr/bin/env bash
set -euo pipefail

apk=$(find ci/ads-spike/build/outputs/apk/debug -name '*.apk' -print -quit)
package="com.shippingbox.adspike.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
adb logcat -c
trap 'adb logcat -d > ads-report/offline-logcat.txt || true' EXIT
adb install --no-incremental "$apk"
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
adb shell am start -W -n "$package/com.shippingbox.adspike.MainActivity" | tee ads-report/launch.txt
grep -Eq '^LaunchState: COLD[[:space:]]*$' ads-report/launch.txt
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/offline-window.xml
grep -F 'Offline probe ready' ads-report/offline-window.xml
adb exec-out screencap -p > ads-report/offline-screen.png
check_offline ads-report/network-after.txt
adb logcat -d -s YandexAds > ads-report/sdk-log.txt
if grep -Fi 'initialized successfully' ads-report/sdk-log.txt; then
    exit 1
fi
