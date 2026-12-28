#!/usr/bin/env bash
set -Eeuo pipefail

prefix=build/android-release-smoke
apk="$RUNNER_TEMP/collectioneer-release-smoke.apk"
package="com.shippingbox.releasesmoke.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"

capture_exit() {
  local status=$?
  trap - EXIT
  set +e
  adb logcat -d > "$prefix-logcat.txt"
  adb shell dumpsys activity activities > "$prefix-activity.txt"
  exit "$status"
}
trap capture_exit EXIT

wait_frame() {
  local screen=$1 file=$2
  for ((attempt=0; attempt<45; attempt++)); do
    adb exec-out screencap -p > "$file"
    if /usr/bin/python3 ci/frame_ready.py "$screen" "$file"; then
      return
    fi
    sleep 1
  done
  echo "Android release HUD frame unavailable: $screen" >&2
  return 1
}

# The real debug warehouse must be rejected by the same release HUD check.
debug_frame=build/android-16k-room.png
/usr/bin/python3 ci/frame_ready.py room "$debug_frame"
if /usr/bin/python3 ci/frame_ready.py release_room "$debug_frame"; then
  echo 'Release HUD detector accepted the debug warehouse' >&2
  exit 1
fi

adb shell am force-stop "com.shippingbox.preview.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
adb install --no-incremental "$apk"
launcher=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$package" | tr -d '\r' | tail -n 1)
[[ "$launcher" == "$package/"* ]]

adb logcat -c
adb shell am start -W -n "$launcher" | tee "$prefix-cold-start.txt"
wait_frame menu "$prefix-menu.png"
adb shell input tap 480 328
wait_frame tutorial "$prefix-room.png"
/usr/bin/python3 ci/frame_ready.py release_room "$prefix-room.png"
adb shell input tap 883 160
wait_frame release_inspect "$prefix-inspect.png"
/usr/bin/python3 ci/frame_ready.py tutorial_dismissed "$prefix-inspect.png"
adb shell input tap 883 160
wait_frame tutorial "$prefix-return.png"
/usr/bin/python3 ci/frame_ready.py release_room "$prefix-return.png"

adb logcat -d > "$prefix-logcat.txt"
grep -F 'COLLECTIONEER_PACKING_READY 1000' "$prefix-logcat.txt"
