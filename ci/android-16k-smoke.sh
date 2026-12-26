#!/usr/bin/env bash
set -Eeuo pipefail

apk="${1:-build/collectioneer-debug.apk}"
package="${2:-com.shippingbox.preview.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}}"
output="${3:-build}"
mkdir -p "$output"
capture_exit() {
  local status=$?
  trap - EXIT
  set +e
  adb logcat -d > "$output/android-16k-logcat.txt"
  adb shell dumpsys activity activities > "$output/android-16k-activity.txt"
  exit "$status"
}
trap capture_exit EXIT

page_size=$(adb shell getconf PAGE_SIZE | tr -d '\r')
printf 'PAGE_SIZE=%s\n' "$page_size" | tee "$output/android-16k-page-size.txt"
[[ "$page_size" == 16384 ]]

sdk="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
"$sdk/build-tools/36.1.0/zipalign" -c -P 16 -v 4 "$apk" > "$output/android-16k-zipalign.txt"
adb shell wm size 960x540
adb shell wm density 160
adb shell settings put secure immersive_mode_confirmations confirmed
# Android 15's 16 KB image crashed in the native loader after incremental install.
adb install --no-incremental "$apk"
launcher=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$package" | tr -d '\r' | tail -n 1)
[[ "$launcher" == "$package/"* ]]

adb logcat -c
adb shell am start -W -n "$launcher" | tee "$output/android-16k-cold-start.txt"
for ((attempt=0; attempt<45; attempt++)); do
  adb exec-out screencap -p > "$output/android-16k-menu.png"
  if /usr/bin/python3 ci/frame_ready.py menu "$output/android-16k-menu.png"; then break; fi
  sleep 1
done
/usr/bin/python3 ci/frame_ready.py menu "$output/android-16k-menu.png"

adb shell input tap 480 328
for ((attempt=0; attempt<60; attempt++)); do
  adb logcat -d > "$output/android-16k-logcat.txt"
  if grep -Fq 'COLLECTIONEER_PACKING_READY 1000' "$output/android-16k-logcat.txt"; then break; fi
  sleep 1
done
grep -F 'COLLECTIONEER_START_MENU_READY 0' "$output/android-16k-logcat.txt"
grep -F 'COLLECTIONEER_PACKING_READY 1000' "$output/android-16k-logcat.txt"
for ((attempt=0; attempt<45; attempt++)); do
  adb exec-out screencap -p > "$output/android-16k-room.png"
  if /usr/bin/python3 ci/frame_ready.py room "$output/android-16k-room.png"; then break; fi
  sleep 1
done
/usr/bin/python3 ci/frame_ready.py room "$output/android-16k-room.png"
