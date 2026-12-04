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
adb shell settings put secure immersive_mode_confirmations confirmed
adb install "$apk"
adb logcat -c
launcher=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$package" | tr -d "\r" | tail -n 1)
[[ "$launcher" == "$package/"* ]]
adb shell am start -W -n "$launcher"
wait_for_log "COLLECTIONEER_WAREHOUSE_READY $BUILD_LABEL"
sleep 2
adb exec-out screencap -p > build/android-warehouse.png
adb shell input tap 220 40
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
sleep 3
adb exec-out screencap -p > build/android-packing.png
adb shell input swipe 480 268 590 268 900
wait_for_log "COLLECTIONEER_ITEM_GRABBED"
adb shell input swipe 500 450 390 450 600
wait_for_log "COLLECTIONEER_CAROUSEL_CHANGED"
if grep -E 'ShaderGLES3: Program linking failed|SCRIPT ERROR|FATAL EXCEPTION' build/android-logcat.txt; then
  exit 1
fi
adb shell input tap 60 40
wait_for_log 'COLLECTIONEER_GAMEPLAY_RESULT'
adb exec-out screencap -p > build/android-gameplay-measure.png
adb shell am force-stop "$package"
adb shell am start -W -n "$launcher"
sleep 2
adb shell input tap 220 40
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 0'
adb logcat -d > build/android-logcat.txt
if grep -E 'ShaderGLES3: Program linking failed|SCRIPT ERROR|FATAL EXCEPTION' build/android-logcat.txt; then
  exit 1
fi
if cmp -s build/android-warehouse.png build/android-packing.png; then
  echo 'Warehouse and gameplay screenshots are identical' >&2
  exit 1
fi
