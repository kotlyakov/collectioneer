#!/usr/bin/env bash
set -euo pipefail

apk=build/collectioneer-debug.apk
package="com.shippingbox.preview.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
trap 'adb logcat -d > build/android-logcat.txt' EXIT

wait_for_log() {
  local marker=$1
  local expected=${2:-1}
  for ((attempt=0; attempt<30; attempt++)); do
    adb logcat -d > build/android-logcat.txt
    if [[ $(grep -Fc "$marker" build/android-logcat.txt) -ge "$expected" ]]; then
      grep -F "$marker" build/android-logcat.txt
      return 0
    fi
    sleep 1
  done
  printf 'Runtime marker missing: %s\n' "$marker" >&2
  return 1
}

# Resolve a reachable item for the actual catalog and baked room in this commit.
fixture=$(godot --headless --path game --fixed-fps 60 --script res://tests/android_drop_fixture.gd)
read -r _ pick_x pick_y drop_x drop_y item_type <<< "$(grep '^ANDROID_DROP ' <<< "$fixture")"
read -r _ wrong_x wrong_y wrong_type <<< "$(grep '^ANDROID_REJECT ' <<< "$fixture")"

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
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
sleep 3
adb exec-out screencap -p > build/android-packing.png
adb shell input swipe "$pick_x" "$pick_y" "$drop_x" "$drop_y" 1000
wait_for_log "COLLECTIONEER_ITEM_GRABBED"
wait_for_log "COLLECTIONEER_ITEM_PACKED 1 $item_type"
adb shell input swipe "$wrong_x" "$wrong_y" "$drop_x" "$drop_y" 1000
wait_for_log "COLLECTIONEER_ITEM_REJECTED 1 $wrong_type"
adb shell input swipe 500 450 390 450 600
wait_for_log "COLLECTIONEER_CAROUSEL_CHANGED"
if grep -E 'ShaderGLES3: Program linking failed|SCRIPT ERROR|FATAL EXCEPTION' build/android-logcat.txt; then
  exit 1
fi
adb shell input tap 60 40
wait_for_log 'COLLECTIONEER_GAMEPLAY_MEASURE scale=100'
sleep 2
adb exec-out screencap -p > build/android-gameplay-measure.png
wait_for_log 'COLLECTIONEER_GAMEPLAY_RESULT scale=100'
adb shell input tap 800 40
wait_for_log 'COLLECTIONEER_GAMEPLAY_MEASURE scale=75'
sleep 2
adb exec-out screencap -p > build/android-gameplay-measure-75.png
wait_for_log 'COLLECTIONEER_GAMEPLAY_RESULT scale=75'
adb shell input tap 190 40
wait_for_log 'COLLECTIONEER_PHYSICS_READY 1000'
sleep 2
adb exec-out screencap -p > build/android-physics.png
adb shell input tap 115 40
wait_for_log 'COLLECTIONEER_PHYSICS_RESULT rest'
adb shell input tap 240 40
wait_for_log 'COLLECTIONEER_PHYSICS_RESULT collision'
grep -E 'COLLECTIONEER_(GAMEPLAY|PHYSICS)_RESULT ' build/android-logcat.txt > build/android-frame-times.txt
adb shell input tap 40 40
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
adb shell am force-stop "$package"
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1' 2
adb logcat -d > build/android-logcat.txt
[[ $(grep -Fc 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt) -eq 1 ]]
if grep -E 'ShaderGLES3: Program linking failed|SCRIPT ERROR|FATAL EXCEPTION' build/android-logcat.txt; then
  exit 1
fi
if cmp -s build/android-physics.png build/android-packing.png; then
  echo 'Physics lab and gameplay screenshots are identical' >&2
  exit 1
fi
