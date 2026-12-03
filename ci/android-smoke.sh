#!/usr/bin/env bash
set -euo pipefail

apk=build/collectioneer-debug.apk
package="com.shippingbox.preview.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
trap 'adb logcat -d > build/android-logcat.txt' EXIT

wait_for_log() {
  local marker=$1
  for ((attempt=0; attempt<30; attempt++)); do
    adb logcat -d > build/android-logcat.txt
    if grep -F "$marker" build/android-logcat.txt; then
      return 0
    fi
    sleep 1
  done
  printf 'Runtime marker missing: %s\n' "$marker" >&2
  return 1
}

adb shell wm size 960x540
adb shell wm density 160
adb shell input keyevent 82
adb install "$apk"
adb logcat -c
adb shell am start -W -n "$package/com.godot.game.GodotApp"
wait_for_log "COLLECTIONEER_WAREHOUSE_READY $BUILD_LABEL"
adb shell input tap 65 40
wait_for_log 'COLLECTIONEER_PHYSICS_READY 1000'
adb exec-out screencap -p > build/android-physics.png
