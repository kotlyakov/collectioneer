#!/usr/bin/env bash
set -euo pipefail

adb shell cmd connectivity airplane-mode enable
adb shell svc wifi disable
adb shell svc data disable
[[ "$(adb shell settings get global airplane_mode_on | tr -d '\r')" == 1 ]]
[[ "$(adb shell settings get global wifi_on | tr -d '\r')" == 0 ]]
apk=$(find ci/ads-spike/build/outputs/apk/debug -name '*.apk' -print -quit)
package="com.shippingbox.adspike.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
adb logcat -c
trap 'adb logcat -d > ads-report/offline-logcat.txt || true' EXIT
adb install --no-incremental "$apk"
adb shell am start -W -n "$package/com.shippingbox.adspike.MainActivity" | tee ads-report/launch.txt
grep -Eq '^LaunchState: COLD[[:space:]]*$' ads-report/launch.txt
adb shell uiautomator dump /sdcard/ads-spike-window.xml
adb exec-out cat /sdcard/ads-spike-window.xml > ads-report/offline-window.xml
grep -F 'Offline probe ready' ads-report/offline-window.xml
adb exec-out screencap -p > ads-report/offline-screen.png
adb logcat -d -s YandexAds > ads-report/sdk-log.txt
if grep -Fi 'initialized successfully' ads-report/sdk-log.txt; then
    exit 1
fi
