#!/usr/bin/env bash
set -Eeuo pipefail

apk=build/collectioneer-debug.apk
package="com.shippingbox.preview.b${GITHUB_RUN_ID}r${GITHUB_RUN_ATTEMPT}"
refresh_log() {
  local pending=build/android-logcat.pending
  local status first_status=0 attempt
  for ((attempt=1; attempt<=3; attempt++)); do
    if timeout -k 2s 8s adb logcat -d > "$pending"; then
      mv "$pending" build/android-logcat.txt
      return
    else
      status=$?
    fi
    if (( first_status == 0 )); then
      first_status=$status
    fi
    if (( status != 255 || attempt == 3 )); then
      break
    fi
    printf 'adb logcat transport lost, retry %d/2\n' "$attempt" >&2
    sleep 2
  done
  rm -f "$pending"
  return "$first_status"
}

capture_exit() {
  local status=$1
  trap - EXIT ERR
  set +e
  if (( status != 0 )); then
    {
      printf 'smoke_exit=%s failure_line=%s\n' "$status" "${failure_line:-unknown}"
      timeout -k 2s 8s adb devices -l || true
      timeout -k 2s 8s adb get-state || true
      free -m || true
    } > build/android-adb-exit.txt 2>&1
  fi
  refresh_log || true
  if [[ -f build/android-before-restart.log ]]; then
    if [[ -f build/android-logcat.txt ]]; then
      cat build/android-logcat.txt >> build/android-before-restart.log
    fi
    mv build/android-before-restart.log build/android-logcat.txt
  fi
  exit "$status"
}
trap 'failure_line=${failure_line:-$LINENO}' ERR
trap 'capture_exit "$?"' EXIT

wait_for_log() {
  local marker=$1
  for ((attempt=0; attempt<30; attempt++)); do
    refresh_log
    if grep -Fq "$marker" build/android-logcat.txt; then
      grep -F "$marker" build/android-logcat.txt
      return 0
    fi
    sleep 1
  done
  printf 'Runtime marker missing: %s\n' "$marker" >&2
  return 1
}

# PACKING_READY is emitted before Android's compositor presents the room.
wait_for_screen() {
  local screen=$1 file=$2 interval=${3:-1}
  shift "$(( $# < 3 ? 2 : 3 ))"
  for ((attempt=0; attempt<45; attempt++)); do
    adb exec-out screencap -p > "$file"
    if /usr/bin/python3 ci/frame_ready.py "$screen" "$file" "$@"; then
      return 0
    fi
    sleep "$interval"
  done
  printf 'Screen did not appear: %s (%s)\n' "$screen" "$file" >&2
  return 1
}

# Tap coordinates are expressed in the 960×540 design space and mapped to
# the presented frame. Centered controls stay centered with aspect expansion.
tap_frame() {
  local frame=$1 y=$2 offset_x=${3:-0} x pixel_y
  read -r x pixel_y <<< "$(/usr/bin/python3 - "$frame" "$y" "$offset_x" <<'PY'
from PIL import Image
import sys
with Image.open(sys.argv[1]) as frame:
    w, h = frame.size
scale = min(w / 960, h / 540)
print(round(w / 2 + int(sys.argv[3]) * scale), round(h / 2 + (int(sys.argv[2]) - 270) * scale))
PY
)"
  adb shell input tap "$x" "$pixel_y"
}

verify_adaptive_settings() {
  local size=$1
  wait_for_screen menu "build/android-start-menu-$size.png"
  tap_frame "build/android-start-menu-$size.png" 386
  wait_for_log 'COLLECTIONEER_SETTINGS_READY sound=0 vibration=0 zoom=125'
  wait_for_screen settings "build/android-start-settings-$size.png"
  tap_frame "build/android-start-settings-$size.png" 215 -95
  tap_frame "build/android-start-settings-$size.png" 386
  wait_for_log 'COLLECTIONEER_SETTINGS_CLOSED'
  wait_for_screen menu "build/android-start-menu-$size.png"
  tap_frame "build/android-start-menu-$size.png" 270
  wait_for_screen loading "build/android-warehouse-loading-$size.png" 0.1
  if /usr/bin/python3 ci/frame_ready.py loading "build/android-start-menu-$size.png"; then
    echo "Loading check accepted the $size start menu" >&2
    exit 1
  fi
  wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
  wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
  wait_for_log 'COLLECTIONEER_TUTORIAL_SHOWN drag'
  local tutorial_screen=tutorial
  if [[ "$size" == cutout ]]; then tutorial_screen=cutout_tutorial; fi
  wait_for_screen "$tutorial_screen" "build/android-tutorial-drag-$size.png"
  tap_frame "build/android-tutorial-drag-$size.png" 156
  wait_for_log 'COLLECTIONEER_TUTORIAL_DISMISSED drag'
}

# Resolve a reachable item for the actual catalog and baked room in this commit.
fixture=$(godot --headless --path game --fixed-fps 60 --script res://tests/android_drop_fixture.gd -- "$PWD/build")
read -r _ pick_x pick_y drop_x drop_y item_type <<< "$(grep '^ANDROID_DROP ' <<< "$fixture")"
read -r _ wrong_x wrong_y wrong_type <<< "$(grep '^ANDROID_REJECT ' <<< "$fixture")"

adb shell wm size 960x540
adb shell wm density 160
adb shell settings put system font_scale 1.3
font_scale=$(adb shell settings get system font_scale | tr -d '\r')
[[ "$font_scale" == 1.3 ]]
printf 'Android font scale: %s\n' "$font_scale" | tee build/android-font-scale.txt
adb shell input keyevent 82
adb shell settings put secure immersive_mode_confirmations confirmed
adb install "$apk"
adb shell cmd connectivity airplane-mode enable
adb shell svc wifi disable
adb shell svc data disable
for ((attempt=0; attempt<10; attempt++)); do
  airplane=$(adb shell settings get global airplane_mode_on | tr -d '\r')
  wifi=$(adb shell settings get global wifi_on | tr -d '\r')
  if [[ "$airplane" == 1 && "$wifi" == 0 ]]; then
    break
  fi
  sleep 1
done
if [[ "$airplane" != 1 || "$wifi" != 0 ]]; then
  printf 'Android offline setup failed: airplane=%s wifi=%s\n' "$airplane" "$wifi" >&2
  exit 1
fi
printf 'Android offline setup: airplane=%s wifi=%s\n' "$airplane" "$wifi"
adb logcat -c
launcher=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$package" | tr -d "\r" | tail -n 1)
[[ "$launcher" == "$package/"* ]]
# Host monotonic time through the first screenshot verified as the menu.
monotonic_ms() {
  /usr/bin/python3 -c 'import time; print(time.monotonic_ns() // 1_000_000)'
}
if [[ -n $(adb shell pidof "$package" || true) ]]; then
  echo 'A game process already exists before the cold launch' >&2
  exit 1
fi
cold_start_ms=$(monotonic_ms)
adb shell am start -W -n "$launcher" | tee build/android-cold-start.txt
wait_for_screen menu build/android-start-menu.png 0.2
cold_menu_ms=$(( $(monotonic_ms) - cold_start_ms ))
grep -Eq '^LaunchState: COLD[[:space:]]*$' build/android-cold-start.txt
(( cold_menu_ms > 0 ))
printf 'COLLECTIONEER_COLD_MENU elapsed_ms=%d\n' "$cold_menu_ms" | tee -a build/android-cold-start.txt
wait_for_log 'COLLECTIONEER_START_MENU_READY 0'
adb shell input tap 480 386
wait_for_log 'COLLECTIONEER_SETTINGS_READY sound=1 vibration=1 zoom=100'
wait_for_screen settings build/android-start-settings.png
adb shell input tap 480 425
wait_for_log 'COLLECTIONEER_LICENSES_OPENED'
wait_for_screen licenses build/android-licenses.png
license_scrolled=false
for attempt in 1 2; do
  adb shell input swipe 480 338 480 232 500
  sleep 1
  adb exec-out screencap -p > build/android-licenses-scrolled.png
  if /usr/bin/python3 - <<'CHECK_LICENSE_SCROLL'
from PIL import Image, ImageChops

region = (312, 204, 645, 349)
with Image.open("build/android-licenses.png") as original, Image.open("build/android-licenses-scrolled.png") as scrolled:
    delta = ImageChops.difference(original.convert("RGB").crop(region), scrolled.convert("RGB").crop(region))
    if sum(max(pixel) > 24 for pixel in delta.getdata()) < 500:
        raise SystemExit("License text did not scroll after the Android gesture")
CHECK_LICENSE_SCROLL
  then
    license_scrolled=true
    break
  fi
  echo "License scroll check failed on gesture $attempt" >&2
done
"$license_scrolled"
adb shell input keyevent KEYCODE_BACK
wait_for_log 'COLLECTIONEER_LICENSES_CLOSED'
wait_for_screen settings build/android-licenses-return.png
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_SETTINGS_SAVED sound=0 vibration=1'
adb shell input tap 480 328
wait_for_log 'COLLECTIONEER_SETTINGS_SAVED sound=0 vibration=0'
adb shell input tap 575 215
wait_for_log 'COLLECTIONEER_ZOOM_SAVED 125'
wait_for_screen settings build/android-start-settings-zoom.png

# Restart the app before entering the room to prove the toggles persist.
adb shell am force-stop "$package"
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 0'
wait_for_screen menu build/android-start-menu-restored.png
adb shell input tap 480 386
wait_for_log 'COLLECTIONEER_SETTINGS_READY sound=0 vibration=0 zoom=125'
wait_for_screen settings build/android-start-settings-muted.png
adb shell input keyevent KEYCODE_BACK
wait_for_log 'COLLECTIONEER_SETTINGS_CLOSED'
wait_for_screen menu build/android-start-settings-closed.png
warehouse_start_ms=$(monotonic_ms)
adb shell input tap 480 328
wait_for_screen loading build/android-warehouse-loading.png 0.1
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
wait_for_screen room build/android-packing.png 0.2
warehouse_frame_ms=$(( $(monotonic_ms) - warehouse_start_ms ))
(( warehouse_frame_ms > 0 ))
printf 'COLLECTIONEER_WAREHOUSE_LOAD elapsed_ms=%d items=1000\n' "$warehouse_frame_ms" | tee build/android-warehouse-load.txt
awk '
  /COLLECTIONEER_WAREHOUSE_SETUP total_us=/ {
    total = sum = 0
    fields = 0
    for (i = 1; i <= NF; i++) {
      if ($i ~ /^total_us=[1-9][0-9]*$/) total = substr($i, 10) + 0
      if ($i ~ /^(catalog|room_orders|heap|restore_ui)_us=[0-9]+$/) {
        split($i, phase, "=")
        sum += phase[2]
        fields++
      }
    }
    if (fields == 4 && total > 0 && sum > 0 && sum <= total && $NF == "geometry_reused=0") {
      print
      valid = 1
      exit
    }
  }
  END { if (!valid) exit 1 }
' build/android-logcat.txt | tee -a build/android-warehouse-load.txt
wait_for_log 'COLLECTIONEER_HEAP_INITIAL_BATCH '
grep -E 'COLLECTIONEER_HEAP_SETUP visual_us=[1-9][0-9]* bodies_us=[1-9][0-9]* lod_reused=0 lod_meshes=1000 lod_vertices=[1-9][0-9]* lod_indices=[1-9][0-9]* lod_buffer_bytes=[1-9][0-9]*$' build/android-logcat.txt | tee -a build/android-warehouse-load.txt
grep -E 'COLLECTIONEER_HEAP_INITIAL_BATCH cells=[1-9][0-9]* total_ms=[0-9.]+ .*geometry_ms=[0-9.]+ commit_ms=[0-9.]+$' build/android-logcat.txt | tee -a build/android-warehouse-load.txt
wait_for_log "COLLECTIONEER_WAREHOUSE_READY $BUILD_LABEL"
wait_for_log 'COLLECTIONEER_ZOOM_APPLIED 125'
wait_for_log 'COLLECTIONEER_TUTORIAL_SHOWN drag'
wait_for_screen tutorial build/android-tutorial-drag.png
adb shell input tap 480 156
wait_for_log 'COLLECTIONEER_TUTORIAL_DISMISSED drag'
wait_for_screen tutorial_dismissed build/android-tutorial-drag-dismissed.png
adb shell input tap 60 40
wait_for_log 'COLLECTIONEER_GAMEPLAY_MEASURE scale=100'
sleep 2
adb exec-out screencap -p > build/android-gameplay-measure.png
# A short swipe over the empty leading space must not leave the open crate off-center.
adb shell input swipe 150 460 130 460 350
# A vertical drag on the neighboring crate lid must not select its order.
adb shell input swipe 665 372 665 435 350
adb shell input swipe "$pick_x" "$pick_y" "$drop_x" "$drop_y" 1000
wait_for_log "COLLECTIONEER_ITEM_GRABBED"
wait_for_log "COLLECTIONEER_ITEM_PACKED 1 $item_type"
wait_for_log "COLLECTIONEER_FEEDBACK pickup sound=0 vibration=0"
wait_for_log "COLLECTIONEER_FEEDBACK delivery sound=0 vibration=0"
for cue in pile zoom; do
  wait_for_log "COLLECTIONEER_TUTORIAL_SHOWN $cue"
  wait_for_screen tutorial "build/android-tutorial-$cue.png"
  adb shell input tap 480 156
  wait_for_log "COLLECTIONEER_TUTORIAL_DISMISSED $cue"
done
wait_for_screen tutorial_dismissed build/android-tutorial-complete.png
wait_for_screen room build/android-packing-delivered.png
# Preserve the actual first delivery before later scenarios select other crates.
adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-first-delivery.dat
test -s build/android-first-delivery.dat
# Let the contact island awakened by the first delivery settle before the
# second fixture swipe; the fixture simulates the same post-delivery state.
sleep 4
# Record across the release so one compositor screenshot cannot miss a
# transient message on a slow emulator.
adb shell screenrecord --time-limit 5 /sdcard/collectioneer-rejection.mp4 &
rejection_recording=$!
sleep 1
adb shell input swipe "$wrong_x" "$wrong_y" "$drop_x" "$drop_y" 1000
wait "$rejection_recording"
adb pull /sdcard/collectioneer-rejection.mp4 build/android-rejection.mp4
mkdir -p build/rejection-frames
ffmpeg -v error -i build/android-rejection.mp4 -vf fps=10 build/rejection-frames/%03d.png
for frame in build/rejection-frames/*.png; do
  if /usr/bin/python3 ci/frame_ready.py rejection "$frame"; then
    cp "$frame" build/android-rejection.png
    break
  fi
done
test -s build/android-rejection.png
wait_for_log "COLLECTIONEER_ITEM_REJECTED 1 $wrong_type"
wait_for_log "COLLECTIONEER_FEEDBACK rejection sound=0 vibration=0"
# Check that the warning clears while the original room is still visible.
wait_for_screen room build/android-rejection-cleared.png
if /usr/bin/python3 ci/frame_ready.py rejection build/android-rejection-cleared.png; then
  echo 'Rejection warning remained visible after the recording ended' >&2
  exit 1
fi
adb shell input swipe 480 465 480 418 400
wait_for_log "COLLECTIONEER_MANIFEST_SCROLLED 1"
sleep 1
adb exec-out screencap -p > build/android-manifest-scroll.png
adb shell input swipe 500 450 390 450 600
wait_for_log 'COLLECTIONEER_CAROUSEL_CHANGED '
selected_order=$(awk '/COLLECTIONEER_CAROUSEL_CHANGED / { selected = $NF } END { print selected }' build/android-logcat.txt)
[[ "$selected_order" =~ ^[0-9]+$ && "$selected_order" -gt 1 && "$selected_order" -le 100 ]]
if grep -E 'ShaderGLES3: Program linking failed|SCRIPT ERROR|FATAL EXCEPTION' build/android-logcat.txt; then
  exit 1
fi
wait_for_log 'COLLECTIONEER_GAMEPLAY_RESULT scale=100'
grep -Eq 'COLLECTIONEER_GAMEPLAY_RESULT scale=100 .*drag\[p95' build/android-logcat.txt
wait_for_log 'COLLECTIONEER_BATCH_RESULT scale=100'
grep -Eq 'COLLECTIONEER_BATCH_RESULT scale=100 cells=[1-9][0-9]* .*geometry_ms=[0-9.]+ commit_ms=[0-9.]+' build/android-logcat.txt
# Keep the sample taken during a real drag, before the pan test overwrites it.
wait_for_log 'COLLECTIONEER_GRAB_LATENCY scale=100 count='
adb shell run-as "$package" cat files/performance-report.cfg > build/android-performance-report-drag.cfg
/usr/bin/python3 - <<'CHECK_GRAB_LATENCY'
import json
from pathlib import Path
import re

# Read only numeric fields because the Godot summary spans multiple lines.
report = Path("build/android-performance-report-drag.cfg").read_text()
section = re.search(r"^\[100\]\s*$(.*?)(?=^\[|\Z)", report, re.M | re.S)
assert section, "Missing 100% gameplay sample"
sample = {key: json.loads(value) for key, value in re.findall(
    r"^(active_bodies_peak|grab_latency_\w+)=(.+)$", section[1], re.M
)}
assert sample["active_bodies_peak"] > 0
assert sample["grab_latency_count"] > 0
assert 0 <= sample["grab_latency_p95_ms"] <= sample["grab_latency_p99_ms"] < float("inf")
CHECK_GRAB_LATENCY
# Exercise the shared zoom path on the installed APK and inspect the scene
# below the controls, above the carton list.
adb exec-out screencap -p > build/android-before-zoom.png
adb shell input tap 921 102
adb shell input tap 921 102
sleep 2
adb exec-out screencap -p > build/android-zoom.png
/usr/bin/python3 - <<'CHECK_ZOOM'
from PIL import Image, ImageChops

region = (260, 145, 700, 300)
with Image.open("build/android-before-zoom.png") as original, Image.open("build/android-zoom.png") as zoomed:
    before = original.convert("RGB").crop(region)
    after = zoomed.convert("RGB").crop(region)
    if len(after.getcolors(256) or range(257)) < 32:
        raise SystemExit("Zoom frame does not contain a rendered room")
    delta = ImageChops.difference(before, after)
    changed = sum(max(rgb) > 16 for rgb in delta.getdata())
    if changed < before.width * before.height * 0.1:
        raise SystemExit("Zoom controls did not visibly change the room")
CHECK_ZOOM
adb shell input tap 879 160
sleep 2
adb exec-out screencap -p > build/android-inspect.png
adb shell input tap 879 160
sleep 2
adb exec-out screencap -p > build/android-after-inspect.png
/usr/bin/python3 - <<'CHECK_INSPECTION'
from PIL import Image

def paper_count(path):
    with Image.open(path) as frame:
        strip = frame.convert("RGB").crop((60, 410, 940, 470))
        return sum(r > 170 and r > g > b and r - b > 18 for r, g, b in strip.getdata())

with Image.open("build/android-inspect.png") as frame:
    if frame.convert("RGB").crop((160, 185, 800, 475)).getcolors(64) is not None:
        raise SystemExit("Inspection frame has no rendered room")

if paper_count("build/android-inspect.png") > paper_count("build/android-zoom.png") * 0.3:
    raise SystemExit("Order labels still cover the inspection view")
if paper_count("build/android-after-inspect.png") < paper_count("build/android-zoom.png") * 0.8:
    raise SystemExit("Order labels did not return after inspection")
CHECK_INSPECTION
refresh_log
adb shell input tap 190 40
wait_for_log 'COLLECTIONEER_PHYSICS_READY 1000'
sleep 2
adb exec-out screencap -p > build/android-physics.png
adb shell input tap 115 40
wait_for_log 'COLLECTIONEER_PHYSICS_RESULT rest'
adb shell input tap 240 40
wait_for_log 'COLLECTIONEER_PHYSICS_RESULT collision'
grep -E 'COLLECTIONEER_((GAMEPLAY|PHYSICS|BATCH|RENDER)_RESULT|GRAB_LATENCY) ' build/android-logcat.txt > build/android-frame-times.txt
# Capture whole-process memory outside the timed intervals.
capture_room_memory() {
  local phase=$1 output="build/android-memory-$1.txt"
  adb shell dumpsys meminfo -s "$memory_pid" > "$output"
  awk -v pid="$memory_pid" -v phase="$phase" '
    $1 == "**" && $2 == "MEMINFO" && $5 == pid { matching_pid = 1 }
    $1 == "TOTAL" && $2 == "PSS:" && $3 ~ /^[1-9][0-9]*$/ { pss = $3 }
    END {
      if (!matching_pid || !pss) exit 1
      printf "COLLECTIONEER_MEMORY phase=%s pid=%s pss_kib=%d\n", phase, pid, pss
    }
  ' "$output" | tee -a build/android-frame-times.txt
}
memory_pid=$(adb shell pidof "$package" | tr -d '\r')
[[ "$memory_pid" =~ ^[1-9][0-9]*$ ]]
capture_room_memory laboratory_with_lod_cache
adb shell input tap 40 40
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
grep -E 'COLLECTIONEER_WAREHOUSE_SETUP .*geometry_reused=1$' build/android-logcat.txt | tee -a build/android-warehouse-load.txt
wait_for_log 'lod_reused=1 lod_meshes=1000'
grep -E 'COLLECTIONEER_HEAP_SETUP visual_us=[0-9]+ bodies_us=[1-9][0-9]* lod_reused=1 lod_meshes=1000 lod_vertices=[1-9][0-9]* lod_indices=[1-9][0-9]* lod_buffer_bytes=[1-9][0-9]*$' build/android-logcat.txt | tee -a build/android-warehouse-load.txt
wait_for_screen order_labels build/android-room-reentered.png 0.2 180 504 828
capture_room_memory warehouse_reentered
adb shell am force-stop "$package"
[[ $(grep -Fc 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt) -eq 1 ]]
# Only the restarted process can satisfy the assertions below.
cp build/android-logcat.txt build/android-before-restart.log
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
grep -Eq 'COLLECTIONEER_WAREHOUSE_SETUP .*geometry_reused=0$' build/android-logcat.txt
wait_for_screen tutorial_dismissed build/android-tutorial-restored.png
if grep -F 'COLLECTIONEER_TUTORIAL_SHOWN ' build/android-logcat.txt; then
  echo 'Dismissed tutorial was shown again after restart' >&2
  exit 1
fi
restored_order=$(awk '/COLLECTIONEER_CAROUSEL_CHANGED / { selected = $NF } END { print selected }' build/android-logcat.txt)
if [[ "$restored_order" != "$selected_order" ]]; then
  printf 'Expected active order %s after restart, got %s\n' "$selected_order" "${restored_order:-missing}" >&2
  exit 1
fi
if grep -F 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt; then
  exit 1
fi
# The restart resets the camera and leaves the same room and order in both
# samples. Forward/reverse swipes over an empty stretch of wall pan the room.
measure_pan() {
  local scale=$1 button_x=$2 screenshot=$3
  adb shell input tap "$button_x" 40
  wait_for_log "COLLECTIONEER_GAMEPLAY_MEASURE scale=$scale"
  sleep 2
  adb shell 'input swipe 105 145 240 145 1200 && input swipe 240 145 105 145 1200'
  adb exec-out screencap -p > "$screenshot"
  wait_for_log "COLLECTIONEER_GAMEPLAY_RESULT scale=$scale"
  wait_for_log "COLLECTIONEER_RENDER_RESULT scale=$scale"
  wait_for_log "COLLECTIONEER_GRAB_LATENCY scale=$scale count=0"
  grep -Eq "COLLECTIONEER_RENDER_RESULT scale=$scale idle_draws=[1-9][0-9]* .*camera_draws=[1-9][0-9]*" build/android-logcat.txt
  awk -v marker="COLLECTIONEER_GAMEPLAY_RESULT scale=$scale " '
    index($0, marker) && match($0, /camera\[p95[^]]* ·  [0-9]+ кадров\]/) {
      count = substr($0, RSTART, RLENGTH)
      sub(/^.* ·  /, "", count)
      if (count + 0 >= 4) ok = 1
    }
    END { exit !ok }
  ' build/android-logcat.txt
}
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
memory_pid=$(adb shell pidof "$package" | tr -d '\r')
[[ "$memory_pid" =~ ^[1-9][0-9]*$ ]]
capture_room_memory before_pan
measure_pan 100 60 build/android-gameplay-pan-100.png
capture_room_memory after_pan
measure_pan 75 800 build/android-gameplay-measure-75.png
grep -E 'COLLECTIONEER_((GAMEPLAY|BATCH|RENDER)_RESULT|GRAB_LATENCY) ' build/android-logcat.txt >> build/android-frame-times.txt
adb shell run-as "$package" cat files/performance-report.cfg > build/android-performance-report.cfg
grep -Fq '[100]' build/android-performance-report.cfg
grep -Fq '[75]' build/android-performance-report.cfg
/usr/bin/python3 - <<'PY'
import json
import os
from pathlib import Path
import re

# Godot's summary is a multiline quoted Variant, so parse just metadata keys.
sections = re.split(r"^\[(100|75)\]\s*$", Path("build/android-performance-report.cfg").read_text(), flags=re.M)
report = dict(zip(sections[1::2], sections[2::2]))
seeds = []
for scale in ("100", "75"):
    entry = {key: json.loads(value) for key, value in re.findall(
        r"^(build|os|os_version|viewport_width|viewport_height|seed|active_bodies_peak|grab_latency_count|grab_latency_p95_ms|grab_latency_p99_ms)=(.+)$", report[scale], flags=re.M
    )}
    assert entry["build"] == os.environ["BUILD_LABEL"], scale
    assert entry["os"] == "Android" and entry["os_version"].strip(), scale
    assert (entry["viewport_width"], entry["viewport_height"]) == (960, 540), scale
    assert isinstance(entry["active_bodies_peak"], int) and 0 <= entry["active_bodies_peak"] <= 1000, scale
    assert entry["grab_latency_count"] == 0, scale
    assert "grab_latency_p95_ms" not in entry and "grab_latency_p99_ms" not in entry, scale
    seeds.append(entry["seed"])
assert isinstance(seeds[0], int) and seeds[0] == seeds[1]
PY
# Verify Android backgrounds the room and resumes the same process and save.
wait_for_activity() {
  local prefix=$1 attempt
  for ((attempt=0; attempt<20; attempt++)); do
    adb shell dumpsys activity activities > build/android-resume-activity.txt
    if awk -v prefix="$prefix" '/topResumedActivity=ActivityRecord/ {
      for (i = 1; i <= NF; i++) if (index($i, prefix) == 1) found = 1
    } END { exit !found }' build/android-resume-activity.txt; then
      return 0
    fi
    sleep 1
  done
  printf 'Foreground activity did not match %s\n' "$prefix" >&2
  return 1
}
wait_for_screen order_labels build/android-camera-default.png 1 180 504 828
adb shell input swipe 105 145 240 145 1200
sleep 1
adb exec-out screencap -p > build/android-camera-panned.png
adb shell input tap 921 102
adb shell input tap 921 102
sleep 1
wait_for_screen order_labels build/android-room-before-background.png 1 180 504 828
room_pid=$(adb shell pidof "$package" | tr -d '\r')
[[ "$room_pid" =~ ^[1-9][0-9]*$ ]]
launcher_home=$(adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tr -d '\r' | tail -n 1)
[[ "$launcher_home" == */* && "$launcher_home" != "$package/"* ]]
adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-before-background.dat
test -s build/android-before-background.dat
adb shell input keyevent KEYCODE_HOME
wait_for_activity "${launcher_home%%/*}/"
cp build/android-resume-activity.txt build/android-home-activity.txt
# Give the old SurfaceView time to detach before requesting the next surface.
sleep 3
adb shell am start -W -n "$launcher"
wait_for_activity "$package/"
wait_for_screen order_labels build/android-room-resumed.png 1 180 504 828
[[ $(adb shell pidof "$package" | tr -d '\r') == "$room_pid" ]]
adb shell -T "run-as $package cat files/room-checkpoint.dat" | cmp - build/android-before-background.dat
printf 'COLLECTIONEER_ROOM_RESUMED pid=%s\n' "$room_pid" >> build/android-frame-times.txt

/usr/bin/python3 - <<'CHECK_RESUMED_CAMERA'
from PIL import Image, ImageChops

region = (260, 145, 700, 300)

def frame(name):
    with Image.open(f"build/android-{name}.png") as screenshot:
        return screenshot.convert("RGB").crop(region)

def difference(before, after):
    changed = sum(max(rgb) > 16 for rgb in ImageChops.difference(before, after).getdata())
    return changed / (before.width * before.height)

default = frame("camera-default")
panned = frame("camera-panned")
zoomed = frame("room-before-background")
resumed = frame("room-resumed")
pan_delta = difference(default, panned)
zoom_delta = difference(panned, zoomed)
resume_delta = difference(zoomed, resumed)
print(f"COLLECTIONEER_CAMERA_RESUME pan={pan_delta:.4f} zoom={zoom_delta:.4f} resume={resume_delta:.4f}")
if pan_delta < 0.1 or zoom_delta < 0.1:
    raise SystemExit("Pan and zoom must visibly change the room before Home")
if resume_delta > 0.03 or difference(default, resumed) < 0.1:
    raise SystemExit("Camera framing changed after Android resumed the room")
CHECK_RESUMED_CAMERA

adb shell input tap 906 40
wait_for_log 'COLLECTIONEER_PERFORMANCE_REPORT_OPENED'
wait_for_screen performance_report build/android-performance-report.png
cp build/android-logcat.txt build/android-before-report-restart.log
adb shell am force-stop "$package"
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
adb shell run-as "$package" cat files/performance-report.cfg | cmp - build/android-performance-report.cfg
adb shell input tap 906 40
wait_for_log 'COLLECTIONEER_PERFORMANCE_REPORT_OPENED'
wait_for_screen performance_report build/android-performance-report-restored.png
/usr/bin/python3 - <<'CHECK_REPORT'
from PIL import Image, ImageChops

region = (125, 45, 835, 447)
with Image.open("build/android-performance-report.png") as original, Image.open("build/android-performance-report-restored.png") as restored:
    before = original.convert("RGB").crop(region)
    after = restored.convert("RGB").crop(region)
    # Antialiasing can round a glyph edge by one RGB value after restart.
    difference = ImageChops.difference(before, after)
    if difference.point(lambda value: 255 if value > 2 else 0).getbbox() is not None:
        raise SystemExit("Restored performance report differs from the original")
CHECK_REPORT
wait_for_log 'COLLECTIONEER_PERFORMANCE_REPORT_COPY_BUTTON '
read -r copy_x copy_y <<< "$(awk '/COLLECTIONEER_PERFORMANCE_REPORT_COPY_BUTTON / {x=$(NF-1); y=$NF} END {print x,y}' build/android-logcat.txt)"
adb shell input tap "$copy_x" "$copy_y"
wait_for_log 'COLLECTIONEER_PERFORMANCE_REPORT_COPIED'
adb exec-out screencap -p > build/android-performance-report-copied.png
if grep -E 'ShaderGLES3: Program linking failed|SCRIPT ERROR|FATAL EXCEPTION' build/android-before-restart.log build/android-before-report-restart.log build/android-logcat.txt; then
  exit 1
fi
if cmp -s build/android-physics.png build/android-packing.png; then
  echo 'Physics lab and gameplay screenshots are identical' >&2
  exit 1
fi

# Use a landscape aspect close to a Pixel 7 Pro while retaining the same
# logical height and the order selected by the real swipe above.
adb shell am force-stop "$package"
adb shell wm size 1170x540
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
verify_adaptive_settings wide
wait_for_screen wide_room build/android-packing-wide.png
adb shell input swipe 613 462 613 417 400
wait_for_log "COLLECTIONEER_MANIFEST_SCROLLED $restored_order"
adb shell input swipe 613 451 390 451 600
wait_for_log "COLLECTIONEER_CAROUSEL_CHANGED $((restored_order + 1))"
wait_for_screen wide_room build/android-packing-wide-swiped.png
adb shell input tap 1094 160
wait_for_screen wide_inspect build/android-inspect-wide.png
adb shell input tap 1094 160
wait_for_screen wide_room build/android-packing-wide-return.png
if grep -E 'ShaderGLES3: Program linking failed|SCRIPT ERROR|FATAL EXCEPTION' build/android-logcat.txt; then
  exit 1
fi

# The emulator exposes the physical cutout only at its native display size.
adb shell am force-stop "$package"
adb shell wm size reset
cutout_overlay=com.android.internal.display.cutout.emulation.tall
adb shell cmd overlay list | grep -F "$cutout_overlay" >/dev/null
adb shell cmd overlay enable-exclusive --category "$cutout_overlay"
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
verify_adaptive_settings cutout
adb shell dumpsys window displays > build/android-cutout-window.txt
grep -E 'DisplayCutout[{]insets=Rect[(][^)]*[1-9]' build/android-cutout-window.txt >/dev/null
wait_for_log 'COLLECTIONEER_INSPECT_SAFE 1 '
read -r inspect_x inspect_y <<< "$(awk '/COLLECTIONEER_INSPECT_SAFE 1 / {x=$(NF-1); y=$NF} END {print x,y}' build/android-logcat.txt)"
cutout_paper_ratio() {
  /usr/bin/python3 - "$1" <<'CHECK_CUTOUT'
import sys
from PIL import Image

with Image.open(sys.argv[1]) as frame:
    strip = frame.convert("RGB").crop((
        round(frame.width * 0.1), round(frame.height * 0.76),
        round(frame.width * 0.9), round(frame.height * 0.87),
    ))
    paper = sum(r > 170 and r > g > b and r - b > 18 for r, g, b in strip.getdata())
    print(round(1000 * paper / (strip.width * strip.height)))
CHECK_CUTOUT
}

wait_for_screen cutout_labels build/android-cutout-room.png
visible=$(cutout_paper_ratio build/android-cutout-room.png)

verify_cutout_manifest_scroll() {
  local order=$1 slot=$2 before=$3 after=$4 label_x label_top label_bottom last_order attempt
  local manifest_scrolled=0
  read -r label_x label_top label_bottom <<< "$(/usr/bin/python3 - "$before" "$slot" <<'PY'
from PIL import Image
import sys
sys.path.insert(0, "ci")
from frame_ready import cutout_label_spans
with Image.open(sys.argv[1]) as frame:
    h = frame.height
    left, right = cutout_label_spans(frame.convert("RGB"))[int(sys.argv[2])]
print((left + right) // 2, round(h * 0.755), round(h * 0.88))
PY
  )"
  adb shell input swipe "$label_x" "$label_bottom" "$label_x" "$label_top" 450
  wait_for_log "COLLECTIONEER_MANIFEST_SCROLLED $order"
  for attempt in {1..10}; do
    adb exec-out screencap -p > "$after"
    if /usr/bin/python3 - "$before" "$after" "$slot" <<'PY'
from PIL import Image, ImageChops
import sys
sys.path.insert(0, "ci")
from frame_ready import cutout_label_spans, three_cutout_labels

with Image.open(sys.argv[1]) as before, Image.open(sys.argv[2]) as after:
    if before.size != after.size or not three_cutout_labels(after.convert("RGB")):
        sys.exit(1)
    h = before.height
    left, right = cutout_label_spans(before.convert("RGB"))[int(sys.argv[3])]
    crop = (left, round(h * 0.755), right, round(h * 0.885))
    delta = ImageChops.difference(before.convert("RGB").crop(crop), after.convert("RGB").crop(crop))
    changed = sum(max(pixel) >= 30 for pixel in delta.getdata())
    sys.exit(0 if changed >= delta.width * delta.height * 0.06 else 1)
PY
    then
      manifest_scrolled=1
      break
    fi
    sleep 1
  done
  [[ "$manifest_scrolled" == 1 ]]
  last_order=$(awk '/COLLECTIONEER_CAROUSEL_CHANGED / { selected = $NF } END { print selected }' build/android-logcat.txt)
  [[ "${last_order:-1}" == "$order" ]]
}

verify_cutout_manifest_scroll "$((restored_order + 1))" 1 build/android-cutout-room.png build/android-cutout-manifest-scroll.png

adb shell input tap "$inspect_x" "$inspect_y"
sleep 2
adb exec-out screencap -p > build/android-cutout-inspect.png
hidden=$(cutout_paper_ratio build/android-cutout-inspect.png)
if /usr/bin/python3 ci/frame_ready.py cutout_labels build/android-cutout-inspect.png; then
  echo "Three carousel labels remained visible in inspection mode" >&2
  exit 1
fi
if (( hidden * 10 > visible * 3 )); then
  echo 'Inspection button did not visibly hide the carousel with the cutout enabled' >&2
  exit 1
fi
# Check both end positions on the same display and with the same cutout.
for order in 1 100; do
  adb shell am force-stop "$package"
  adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < "build/android-order-$order.dat"
  adb logcat -c
  adb shell am start -W -n "$launcher"
  wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
  wait_for_screen menu "build/android-cutout-menu-$order.png"
  tap_frame "build/android-cutout-menu-$order.png" 270
  wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
  slot=0
  if [[ "$order" == 100 ]]; then
    slot=2
    wait_for_log "COLLECTIONEER_CAROUSEL_CHANGED $order"
  fi
  wait_for_screen cutout_labels "build/android-cutout-order-$order.png" 1 "$slot"
  verify_cutout_manifest_scroll "$order" "$slot" "build/android-cutout-order-$order.png" "build/android-cutout-order-$order-scrolled.png"
done
# Restore the compact fixture with one packed item and stable item positions.
mkdir -p build/cutout
cutout_fixture=$(godot --headless --path game --fixed-fps 60 --script res://tests/android_drop_fixture.gd -- "$PWD/build/cutout" --cutout)
read -r _ _ _ cutout_drop_x cutout_drop_y _ <<< "$(grep '^ANDROID_DROP ' <<< "$cutout_fixture")"
read -r _ cutout_pick_x cutout_pick_y cutout_type <<< "$(grep '^ANDROID_REJECT ' <<< "$cutout_fixture")"
adb shell am force-stop "$package"
adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < build/cutout/android-order-1.dat
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
wait_for_screen menu build/android-cutout-rejection-menu.png
tap_frame build/android-cutout-rejection-menu.png 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
wait_for_screen cutout_labels build/android-cutout-rejection-before.png
read -r pick_px pick_py drop_px drop_py <<< "$(/usr/bin/python3 - build/android-cutout-rejection-before.png "$cutout_pick_x" "$cutout_pick_y" "$cutout_drop_x" "$cutout_drop_y" <<'PY'
from PIL import Image
import sys
with Image.open(sys.argv[1]) as frame:
    scale = frame.width / 1080
print(*(round(int(value) * scale) for value in sys.argv[2:]))
PY
)"
adb shell screenrecord --time-limit 5 /sdcard/collectioneer-cutout-rejection.mp4 &
cutout_recording=$!
sleep 1
adb shell input swipe "$pick_px" "$pick_py" "$drop_px" "$drop_py" 1000
wait "$cutout_recording"
adb pull /sdcard/collectioneer-cutout-rejection.mp4 build/android-cutout-rejection.mp4
mkdir -p build/cutout-rejection-frames
ffmpeg -v error -i build/android-cutout-rejection.mp4 -vf fps=10 build/cutout-rejection-frames/%03d.png
for frame in build/cutout-rejection-frames/*.png; do
  if /usr/bin/python3 ci/frame_ready.py rejection "$frame"; then
    cp "$frame" build/android-cutout-rejection.png
    break
  fi
done
test -s build/android-cutout-rejection.png
wait_for_log "COLLECTIONEER_ITEM_REJECTED 1 $cutout_type"
wait_for_log "COLLECTIONEER_REBOUND_HEAP_CONTACT 1 $cutout_type"
if grep -F 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt; then
  exit 1
fi
cp build/android-logcat.txt build/android-cutout-rejection.log
wait_for_screen cutout_labels build/android-cutout-rejection-cleared.png
if /usr/bin/python3 ci/frame_ready.py rejection build/android-cutout-rejection-cleared.png; then
  echo 'Rejection warning remained visible on the cutout display' >&2
  exit 1
fi
# Preserve the actual checkpoint created by the rejected drop.
adb shell input keyevent KEYCODE_HOME
adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-cutout-rejection-checkpoint.dat
godot --headless --path game --fixed-fps 60 --script res://tests/android_rebound_checkpoint.gd -- \
  "$PWD/build/cutout/android-order-1.dat" "$PWD/build/android-cutout-rejection-checkpoint.dat" "$cutout_type" \
  | tee build/android-cutout-rejection-checkpoint.log
adb shell am force-stop "$package"
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
wait_for_screen menu build/android-cutout-rejection-relaunch-menu.png
tap_frame build/android-cutout-rejection-relaunch-menu.png 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
wait_for_screen cutout_labels build/android-cutout-rejection-restored.png
cp build/android-logcat.txt build/android-cutout-rejection-restored.log
# Inspect the actual smallest warehouse model through the Android controls.
inspection=$(godot --headless --path game --fixed-fps 60 --script res://tests/android_inspect_fixture.gd -- "$PWD/build/android-pin.dat")
read -r _ pin_type zoom_steps _ _ _ _ <<< "$(grep '^ANDROID_INSPECT ' <<< "$inspection")"
[[ "$pin_type" == push_pin ]]
adb shell am force-stop "$package"
adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < build/android-pin.dat
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
wait_for_screen menu build/android-cutout-pin-menu.png
tap_frame build/android-cutout-pin-menu.png 270
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
wait_for_log 'COLLECTIONEER_INSPECT_SAFE 1 '
read -r inspect_x inspect_y <<< "$(awk '/COLLECTIONEER_INSPECT_SAFE 1 / {x=$(NF-1); y=$NF} END {print x,y}' build/android-logcat.txt)"
wait_for_screen cutout_labels build/android-cutout-pin-before.png 1 0
adb shell input tap "$inspect_x" "$inspect_y"
sleep 1
adb exec-out screencap -p > build/android-cutout-pin-unzoomed.png
if /usr/bin/python3 ci/frame_ready.py pin_closeup build/android-cutout-pin-unzoomed.png; then
  echo 'The unzoomed inspection frame was mistaken for a close-up' >&2
  exit 1
fi
for ((tap=0; tap<zoom_steps; tap++)); do
  adb shell input tap "$((inspect_x + 22))" "$((inspect_y - 34))"
done
wait_for_screen pin_closeup build/android-cutout-pin-closeup.png
for ((tap=0; tap<zoom_steps; tap++)); do
  adb shell input tap "$((inspect_x - 11))" "$((inspect_y - 34))"
done
adb shell input tap "$inspect_x" "$inspect_y"
wait_for_screen cutout_labels build/android-cutout-pin-return.png 1 0
if /usr/bin/python3 ci/frame_ready.py pin_closeup build/android-cutout-pin-return.png; then
  echo 'Close-up remained visible after returning to the warehouse overview' >&2
  exit 1
fi
# The inspection fixture places the pin on the ordinary center ray.
read -r pin_x pin_y <<< "$(/usr/bin/python3 - <<'PIN_CENTER'
from PIL import Image

with Image.open("build/android-cutout-pin-return.png") as frame:
    print(frame.width // 2, frame.height // 2)
PIN_CENTER
)"
adb shell input swipe "$pin_x" "$pin_y" "$pin_x" "$pin_y" 600
wait_for_log "COLLECTIONEER_ITEM_GRABBED $pin_type"
wait_for_log "COLLECTIONEER_ITEM_RELEASED_OUTSIDE $pin_type"
wait_for_screen cutout_labels build/android-cutout-pin-grab-return.png 1 0
if grep -E 'COLLECTIONEER_ITEM_(PACKED|REJECTED) ' build/android-logcat.txt; then
  echo 'Dropping the pin back on the warehouse changed an order' >&2
  exit 1
fi
verify_cutout_manifest_scroll 1 0 build/android-cutout-pin-grab-return.png build/android-cutout-pin-return-scrolled.png
read -r swipe_x swipe_end swipe_y <<< "$(/usr/bin/python3 - <<'PIN_LABEL'
from PIL import Image
import sys
sys.path.insert(0, "ci")
from frame_ready import cutout_label_spans

with Image.open("build/android-cutout-pin-return-scrolled.png") as frame:
    left, right = cutout_label_spans(frame.convert("RGB"))[0]
    start = (left + right) // 2
    print(start, start - round(frame.width * 0.17), round(frame.height * 0.84))
PIN_LABEL
)"
adb shell input swipe "$swipe_x" "$swipe_y" "$swipe_end" "$swipe_y" 600
wait_for_log 'COLLECTIONEER_CAROUSEL_CHANGED 2'
wait_for_screen cutout_labels build/android-cutout-pin-return-order-2.png 1 1
# Wait for the real autosave before stopping the process.
compact_checkpoint="$PWD/build/android-cutout-order-2.dat"
compact_saved=0
for ((attempt=0; attempt<12; attempt++)); do
  adb shell -T "run-as $package cat files/room-checkpoint.dat" > "$compact_checkpoint"
  if godot --headless --path game --script res://tests/android_cancel_checkpoint.gd -- "$compact_checkpoint" 0 2 > build/android-cutout-order-2-save.txt 2>&1; then
    compact_saved=1
    break
  fi
  sleep 1
done
cat build/android-cutout-order-2-save.txt
[[ "$compact_saved" == 1 ]]
adb shell am force-stop "$package"
adb logcat -d >> build/android-before-restart.log
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
wait_for_screen menu build/android-cutout-pin-restored-menu.png
tap_frame build/android-cutout-pin-restored-menu.png 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 0'
wait_for_log 'COLLECTIONEER_CAROUSEL_CHANGED 2'
wait_for_screen cutout_labels build/android-cutout-pin-restored-order-2.png 1 1
if /usr/bin/python3 ci/frame_ready.py cutout_labels build/android-cutout-pin-restored-order-2.png 0; then
  echo 'The restored compact frame still centers the first order' >&2
  exit 1
fi
adb shell cmd overlay disable "$cutout_overlay"

# Validate both a middle order and the far end of the carousel.
adb shell wm size 960x540
for order in 50 100; do
  read -r _ _ left center right <<< "$(grep "^ANDROID_ORDER_LABELS $order " <<< "$fixture")"
  adb shell am force-stop "$package"
  adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < "build/android-order-$order.dat"
  adb logcat -c
  adb shell am start -W -n "$launcher"
  wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
  adb shell input tap 480 270
  wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
  wait_for_log "COLLECTIONEER_CAROUSEL_CHANGED $order"
  wait_for_screen order_labels "build/android-order-$order.png" 1 "$left" "$center" "$right"
  label_x=$center
  if [[ "$order" == 100 ]]; then label_x=$right; fi
  adb shell input swipe "$label_x" 465 "$label_x" 418 400
  wait_for_log "COLLECTIONEER_MANIFEST_SCROLLED $order"
done

# Restore a completed session, verify the victory screen, then return to the room.
adb shell am force-stop "$package"
adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < build/android-completed.dat
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1000'
wait_for_log 'COLLECTIONEER_VICTORY_READY'
wait_for_screen victory build/android-victory.png
adb shell input tap 373 352
wait_for_log 'COLLECTIONEER_VICTORY_DISMISSED'
wait_for_screen victory_dismissed build/android-victory-dismissed.png

# Reopen the completed session and exercise both confirmation choices.
adb shell am force-stop "$package"
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1000'
wait_for_log 'COLLECTIONEER_VICTORY_READY'
wait_for_screen victory build/android-victory-reopened.png
adb shell input tap 587 352
wait_for_log 'COLLECTIONEER_RESTART_CONFIRMATION'
adb shell input tap 373 352
wait_for_log 'COLLECTIONEER_RESTART_CANCELLED'
wait_for_screen victory build/android-victory-restart-cancelled.png
adb shell input tap 587 352
for ((attempt=0; attempt<30; attempt++)); do
  refresh_log
  if [[ $(grep -Fc 'COLLECTIONEER_RESTART_CONFIRMATION' build/android-logcat.txt) -ge 2 ]]; then
    break
  fi
  sleep 1
done
[[ $(grep -Fc 'COLLECTIONEER_RESTART_CONFIRMATION' build/android-logcat.txt) -ge 2 ]]
adb shell input tap 587 352
wait_for_log 'COLLECTIONEER_RESTART_CONFIRMED'
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
wait_for_screen room build/android-victory-restart-room.png

# A process restart must still open order 1 with all items available.
cp build/android-logcat.txt build/android-before-restart.log
adb shell am force-stop "$package"
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 0'
adb shell input tap 480 328
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
wait_for_screen room build/android-victory-restart-restored.png
refresh_log
if grep -E 'COLLECTIONEER_VICTORY_READY|COLLECTIONEER_PROGRESS_RESTORED [1-9]|SCRIPT ERROR|FATAL EXCEPTION' build/android-logcat.txt; then
  exit 1
fi

# Confirming New Game from the start screen must clear saved progress.
adb shell am force-stop "$package"
adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < build/android-completed.dat
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
wait_for_screen menu build/android-start-menu-saved.png
adb shell input tap 480 328
wait_for_log 'COLLECTIONEER_START_CONFIRMATION'
adb exec-out screencap -p > build/android-start-confirmation.png
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_START_CANCELLED'
adb shell -T "run-as $package cat files/room-checkpoint.dat" | cmp - build/android-completed.dat
adb logcat -d >> build/android-before-restart.log
adb logcat -c
adb shell input tap 480 328
wait_for_log 'COLLECTIONEER_START_CONFIRMATION'
adb shell input tap 480 328
wait_for_log 'COLLECTIONEER_START_NEW_GAME'
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
wait_for_screen room build/android-start-new-game.png
if adb shell run-as "$package" test -f files/room-checkpoint.dat; then
  echo 'Completed checkpoint remained after New Game' >&2
  exit 1
fi

# Start from the baked heap left by New Game. Move the globe aside, then
# touch the same point to pick up the cufflink that it had covered.
adb shell input swipe 480 236 700 300 1000
wait_for_log 'COLLECTIONEER_ITEM_GRABBED mini_school_globe'
sleep 3
adb exec-out screencap -p > build/android-start-uncovered-heap.png
# Keep the finger down until Home cancels the real grab.
grab_pid=$(adb shell pidof "$package" | tr -d '\r')
[[ "$grab_pid" =~ ^[1-9][0-9]*$ ]]
adb shell input motionevent DOWN 480 236
wait_for_log 'COLLECTIONEER_ITEM_GRABBED cufflink'
adb exec-out screencap -p > build/android-start-uncovered-cufflink.png
adb shell input keyevent KEYCODE_HOME
wait_for_log 'COLLECTIONEER_GRAB_CANCELLED cufflink'
wait_for_activity "${launcher_home%%/*}/"
sleep 3
adb shell am start -W -n "$launcher"
wait_for_activity "$package/"
wait_for_screen room build/android-grab-cancel-resumed.png
[[ $(adb shell pidof "$package" | tr -d '\r') == "$grab_pid" ]]
adb shell input motionevent UP "$drop_x" "$drop_y"
refresh_log
# Android pause legitimately saves loose item poses. Verify zero deliveries.
adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-grab-cancel-checkpoint.dat
godot --headless --path game --script res://tests/android_cancel_checkpoint.gd -- "$PWD/build/android-grab-cancel-checkpoint.dat"
if grep -E 'COLLECTIONEER_ITEM_(PACKED|REJECTED) ' build/android-logcat.txt; then
  echo 'The interrupted grab altered the order' >&2
  exit 1
fi
# Resolve an untouched item using the real Android checkpoint after Home.
resume_fixture=$(godot --headless --path game --fixed-fps 60 --script res://tests/android_drop_fixture.gd -- "$PWD/build/android-grab-cancel-checkpoint.dat" --resumed)
read -r _ resume_x resume_y resume_type <<< "$(grep '^ANDROID_RESUME_PICK ' <<< "$resume_fixture")"
adb logcat -d >> build/android-before-restart.log
adb logcat -c
adb shell input swipe "$resume_x" "$resume_y" "$resume_x" "$resume_y" 600
wait_for_log "COLLECTIONEER_ITEM_GRABBED $resume_type"
wait_for_log "COLLECTIONEER_ITEM_RELEASED_OUTSIDE $resume_type"
if grep -E 'COLLECTIONEER_ITEM_(PACKED|REJECTED) ' build/android-logcat.txt; then
  echo 'Moving the occluder or picking up the cufflink altered the order' >&2
  exit 1
fi

# A valid drop must still reach the active order after touch recovery.
read -r _ resume_drop_x resume_drop_y resume_drop_type <<< "$(grep '^ANDROID_RESUME_DROP ' <<< "$resume_fixture")"
adb shell input swipe "$resume_drop_x" "$resume_drop_y" "$drop_x" "$drop_y" 1000
wait_for_log "COLLECTIONEER_ITEM_GRABBED $resume_drop_type"
wait_for_log "COLLECTIONEER_ITEM_PACKED 1 $resume_drop_type"
[[ $(grep -Fc 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt) -eq 1 ]]
adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-resumed-delivery.dat
godot --headless --path game --script res://tests/android_cancel_checkpoint.gd -- "$PWD/build/android-resumed-delivery.dat" 1

# Restore the checkpoint created by the original Android delivery. Require
# both the stored item mesh and the count glyph to match the delivered frame.
adb shell am force-stop "$package"
adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < build/android-first-delivery.dat
# Simulate interruption after writing only the beginning of the temporary save.
head -c 64 build/android-first-delivery.dat > build/android-interrupted-save.dat
test "$(wc -c < build/android-first-delivery.dat)" -gt 64
adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat.tmp'" < build/android-interrupted-save.dat
adb shell -T "run-as $package cat files/room-checkpoint.dat.tmp" | cmp - build/android-interrupted-save.dat
adb logcat -d >> build/android-before-restart.log
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
wait_for_log 'COLLECTIONEER_PACKING_READY 1000'
for attempt in {1..20}; do
  adb exec-out screencap -p > build/android-packing-delivery-restored.png
  if /usr/bin/python3 - <<'PY'
from PIL import Image, ImageChops

frames = [Image.open(path).convert("RGB") for path in (
    "build/android-packing.png",
    "build/android-packing-delivered.png",
    "build/android-packing-delivery-restored.png",
)]
if any(frame.size != (960, 540) for frame in frames):
    raise SystemExit(1)

def changed(first, second):
    return sum(max(pixel) >= 24 for pixel in ImageChops.difference(first, second).getdata())

# The upper box interior shows the dryer. The lower area includes its count.
for bounds in ((452, 366, 508, 399), (440, 436, 512, 466)):
    empty, packed, restored = (frame.crop(bounds) for frame in frames)
    delivery_delta = changed(empty, packed)
    if delivery_delta < 20 or changed(packed, restored) * 3 > delivery_delta:
        raise SystemExit(1)
PY
  then
    restored_display=1
    break
  fi
  sleep 1
done
if [[ ${restored_display:-0} != 1 ]]; then
  echo 'The restored crate contents or label did not match the delivered frame' >&2
  exit 1
fi
if grep -F 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt; then
  echo 'Reloading the packed crate triggered an additional delivery' >&2
  exit 1
fi

adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-after-interrupted-save.dat
godot --headless --path game --script res://tests/android_cancel_checkpoint.gd -- "$PWD/build/android-after-interrupted-save.dat" 1
printf 'COLLECTIONEER_INTERRUPTED_SAVE_RESTORED deliveries=1\n' | tee -a build/android-frame-times.txt

# A normal selection save must replace the stale temporary payload.
adb shell input swipe 500 450 390 450 600
wait_for_log 'COLLECTIONEER_CAROUSEL_CHANGED 2'
for ((attempt=0; attempt<20; attempt++)); do
  if ! adb shell run-as "$package" test -f files/room-checkpoint.dat.tmp; then
    break
  fi
  sleep 1
done
if adb shell run-as "$package" test -f files/room-checkpoint.dat.tmp; then
  echo 'Saving a new order selection did not replace the interrupted temporary file' >&2
  exit 1
fi
adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-after-interrupted-save-order-2.dat
godot --headless --path game --script res://tests/android_cancel_checkpoint.gd -- "$PWD/build/android-after-interrupted-save-order-2.dat" 1 2

# Reopen the first order with one real delivery, then make the second.
adb shell am force-stop "$package"
adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < build/android-first-delivery.dat
adb logcat -d >> build/android-before-restart.log
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 1'
wait_for_screen room build/android-second-delivery-before.png
adb exec-out screencap -p > build/android-second-delivery-before.png
second_fixture=$(godot --headless --path game --fixed-fps 60 --script res://tests/android_drop_fixture.gd -- "$PWD/build/android-first-delivery.dat" --next-delivery)
read -r _ second_x second_y second_type <<< "$(grep '^ANDROID_NEXT_DELIVERY ' <<< "$second_fixture")"
[[ "$second_type" != "$item_type" ]]
adb shell input swipe "$second_x" "$second_y" "$drop_x" "$drop_y" 1000
wait_for_log "COLLECTIONEER_ITEM_PACKED 1 $second_type"
[[ $(grep -Fc 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt) -eq 1 ]]
adb shell -T "run-as $package cat files/room-checkpoint.dat" > build/android-second-delivery.dat
godot --headless --path game --script res://tests/android_cancel_checkpoint.gd -- "$PWD/build/android-second-delivery.dat" 2
sleep 1
wait_for_screen room build/android-second-delivery-packed.png
adb shell am force-stop "$package"
adb logcat -d >> build/android-before-restart.log
adb logcat -c
adb shell am start -W -n "$launcher"
wait_for_log 'COLLECTIONEER_START_MENU_READY 1'
adb shell input tap 480 270
wait_for_log 'COLLECTIONEER_PROGRESS_RESTORED 2'
wait_for_screen room build/android-second-delivery-restored.png
sleep 1
adb exec-out screencap -p > build/android-second-delivery-restored.png
/usr/bin/python3 - <<'CHECK_SECOND_DELIVERY'
from PIL import Image, ImageChops

frames = [Image.open(f"build/android-second-delivery-{name}.png").convert("RGB")
          for name in ("before", "packed", "restored")]

def changed(first, second):
    return sum(max(pixel) >= 24 for pixel in ImageChops.difference(first, second).getdata())

bounds = (405, 350, 560, 401)
single, pair, restored = (frame.crop(bounds) for frame in frames)
delivery_delta = changed(single, pair)
restore_delta = changed(pair, restored)
print(f"Second delivery crate: delivery={delivery_delta}, restore={restore_delta}")
if delivery_delta < 8 or restore_delta * 3 > delivery_delta:
    raise SystemExit("Second delivery did not change and restore the crate interior")
CHECK_SECOND_DELIVERY
for delivered_type in "$item_type" "$second_type"; do
  wait_for_log "COLLECTIONEER_MANIFEST_ROW 1 $delivered_type " |
    grep -Eq ' 1/1$'
done
if grep -F 'COLLECTIONEER_ITEM_PACKED ' build/android-logcat.txt; then
  echo 'Reloading the two delivered models triggered another delivery' >&2
  exit 1
fi

sha256sum -c build/collectioneer-debug.apk.sha256
cat build/collectioneer-debug.apk.sha256
