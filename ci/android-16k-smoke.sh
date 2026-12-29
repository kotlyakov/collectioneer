#!/usr/bin/env bash
set -Eeuo pipefail

apk=build/collectioneer-debug.apk
package="com.shippingbox.preview.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
capture_exit() {
  local status=$?
  trap - EXIT
  set +e
  adb logcat -d > build/android-16k-logcat.txt
  adb shell dumpsys activity activities > build/android-16k-activity.txt
  exit "$status"
}
trap capture_exit EXIT

refresh_log() {
  local attempt status
  local pending=build/android-16k-logcat.pending
  for ((attempt=1; attempt<=3; attempt++)); do
    if timeout -k 2s 8s adb logcat -d > "$pending"; then
      mv "$pending" build/android-16k-logcat.txt
      return
    else
      status=$?
    fi
    if (( status != 255 || attempt == 3 )); then
      rm -f "$pending"
      return "$status"
    fi
    printf 'adb logcat transport lost, retry %d/2\n' "$attempt" >&2
    sleep 2
  done
}

page_size=$(adb shell getconf PAGE_SIZE | tr -d '\r')
printf 'PAGE_SIZE=%s\n' "$page_size" | tee build/android-16k-page-size.txt
[[ "$page_size" == 16384 ]]

sdk="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
"$sdk/build-tools/36.1.0/zipalign" -c -P 16 -v 4 "$apk" > build/android-16k-zipalign.txt
adb shell wm size 960x540
adb shell wm density 160
adb shell settings put secure immersive_mode_confirmations confirmed
# Android 15's 16 KB image crashed in the native loader after incremental install.
adb install --no-incremental "$apk"
launcher=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$package" | tr -d '\r' | tail -n 1)
[[ "$launcher" == "$package/"* ]]

for launch in 1 2; do
  adb logcat -c
  adb shell am start -W -n "$launcher" | tee build/android-16k-cold-start.txt
  for ((attempt=0; attempt<45; attempt++)); do
    adb exec-out screencap -p > build/android-16k-menu.png
    if /usr/bin/python3 ci/frame_ready.py menu build/android-16k-menu.png; then break; fi
    sleep 1
  done
  if /usr/bin/python3 ci/frame_ready.py menu build/android-16k-menu.png; then break; fi
  if (( launch == 2 )); then exit 1; fi

  # The API 36 emulator can recreate the Godot activity before the first frame.
  refresh_log
  log=build/android-16k-logcat.txt
  grep -Fq 'GodotActivity: Force quitting Godot instance' "$log" || exit 1
  # The same recreation can destroy the surface after the renderer starts.
  if ! grep -Fq 'Condition "!_start_success" is true.' "$log"; then
    grep -Fq 'GodotActivity: Destroying GodotActivity' "$log" || exit 1
    grep -Eq 'EGL_emulation: .*swapBuffers.*EGL_BAD_SURFACE' "$log" || exit 1
  fi
  if grep -Fq 'COLLECTIONEER_START_MENU_READY' "$log"; then exit 1; fi
  cp "$log" build/android-16k-first-launch-logcat.txt
  cp build/android-16k-menu.png build/android-16k-first-launch-menu.png
  echo 'Godot quit before menu readiness on the 16 KiB emulator. Retrying once.' >&2
  adb shell am force-stop "$package"
done

adb shell input tap 480 328
for ((attempt=0; attempt<60; attempt++)); do
  refresh_log
  if grep -Fq 'COLLECTIONEER_PACKING_READY 1000' build/android-16k-logcat.txt; then break; fi
  sleep 1
done
grep -F 'COLLECTIONEER_START_MENU_READY 0' build/android-16k-logcat.txt
grep -F 'COLLECTIONEER_PACKING_READY 1000' build/android-16k-logcat.txt
for ((attempt=0; attempt<45; attempt++)); do
  adb exec-out screencap -p > build/android-16k-room.png
  if /usr/bin/python3 ci/frame_ready.py room build/android-16k-room.png; then break; fi
  sleep 1
done
/usr/bin/python3 ci/frame_ready.py room build/android-16k-room.png
