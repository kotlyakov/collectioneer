#!/usr/bin/env bash
set -euo pipefail

package=${ADS_GAME_PACKAGE:?}
out=${ADS_GAME_OUTPUT:?}
mkdir -p "$out"
launcher=$(adb shell cmd package resolve-activity --brief "$package" | tr -d '\r' | tail -n 1)
[[ "$launcher" == "$package/"* ]]

fixture="$(realpath "$out")/first-order.dat"
godot --headless --path "$ADS_GAME_PROJECT" --fixed-fps 60 --script res://tests/android_drop_fixture.gd -- "$fixture" --seed-first-order > "$out/seed.log"
godot --headless --path "$ADS_GAME_PROJECT" --fixed-fps 60 --script res://tests/android_drop_fixture.gd -- "$fixture" --next-delivery > "$out/pick.log"
read -r _ seeded drop_x drop_y <<< "$(grep '^ANDROID_FIRST_ORDER_FINAL_DROP ' "$out/seed.log")"
read -r _ pick_x pick_y item <<< "$(grep '^ANDROID_NEXT_DELIVERY ' "$out/pick.log")"
[[ "$seeded" =~ ^[0-9]+$ && -n "$item" ]]
completed=$((seeded + 1))

wait_log() {
    local marker=$1
    for ((attempt=0; attempt<35; attempt++)); do
        adb logcat -d > "$out/$case_name.log"
        if grep -Fq "$marker" "$out/$case_name.log"; then return; fi
        sleep 1
    done
    printf 'Missing Android marker: %s\n' "$marker" >&2
    return 1
}

wait_room() {
    local image=$1
    for ((attempt=0; attempt<35; attempt++)); do
        adb exec-out screencap -p > "$image"
        if /usr/bin/python3 ci/frame_ready.py room "$image"; then return; fi
        sleep 1
    done
    printf 'Room did not render: %s\n' "$image" >&2
    return 1
}

seed_last_delivery() {
    adb shell am force-stop "$package"
    adb shell -T "run-as $package sh -c 'cat > files/room-checkpoint.dat'" < "$fixture"
    printf '[seen]\ndrag=true\npile=true\nzoom=true\n' |
        adb shell -T "run-as $package sh -c 'cat > files/gesture-tutorial.cfg'"
}

open_saved_room() {
    local restored=$1
    shift
    adb logcat -c
    adb shell am start -W -n "$launcher" "$@" > "$out/$case_name-launch.txt"
    wait_log 'COLLECTIONEER_ADS_BRIDGE_READY'
    wait_log 'COLLECTIONEER_START_MENU_READY 1'
    adb shell input tap 480 270
    wait_log "COLLECTIONEER_PROGRESS_RESTORED $restored"
    wait_room "$out/$case_name-before.png"
    if grep -Fq 'DEMO_REQUEST' "$out/$case_name.log"; then
        echo 'A restored room must not request the demo' >&2
        return 1
    fi
}

deliver_last_item() {
    adb shell input swipe "$pick_x" "$pick_y" "$drop_x" "$drop_y" 1000
    wait_log "COLLECTIONEER_ITEM_PACKED 1 $item"
    wait_log 'COLLECTIONEER_CAROUSEL_CHANGED 2'
    [[ $(grep -Fc 'COLLECTIONEER_ITEM_PACKED ' "$out/$case_name.log") -eq 1 ]]
}

dump_window() {
    local window=/sdcard/collectioneer-demo-window.xml
    local output=$1
    for attempt in 1 2 3; do
        adb shell rm -f "$window"
        if adb shell uiautomator dump "$window" > "$output.dump-$attempt.log" 2>&1 &&
            adb exec-out cat "$window" > "$output" 2>> "$output.dump-$attempt.log" &&
            grep -q '</hierarchy>' "$output"; then
            return
        fi
        cat "$output.dump-$attempt.log" >&2
        sleep 1
    done
    echo "Could not capture a fresh dialog hierarchy: $output" >&2
    return 1
}
start_measurement() {
    adb shell input tap 60 40
    wait_log 'COLLECTIONEER_GAMEPLAY_MEASURE scale=100'
    sleep 1
}

show_banner() {
    seed_last_delivery
    open_saved_room "$seeded"
    if [[ "$case_name" == dismiss ]]; then start_measurement; fi
    deliver_last_item
    wait_log 'DEMO_IMPRESSION'
    python3 - "$out/$case_name.log" <<'PYTHON'
import sys

log = open(sys.argv[1]).read()
assert log.index("COLLECTIONEER_ITEM_PACKED 1 ") < log.index("COLLECTIONEER_CAROUSEL_CHANGED 2") < log.index("DEMO_REQUEST")
assert log.count("DEMO_REQUEST") == 1
assert log.index("DEMO_PENDING") < log.index("DEMO_REQUEST") < log.index("DEMO_PRESENTED") < log.index("DEMO_IMPRESSION")
assert "RESULT hidden-impression" not in log
PYTHON
    dump_window "$out/$case_name-banner-window.xml"
    grep -Fq 'text="Продолжить"' "$out/$case_name-banner-window.xml"
    for ((attempt=0; attempt<8; attempt++)); do
        adb exec-out screencap -p > "$out/$case_name-banner-visible.png"
        if /usr/bin/python3 ci/ads-game/check-banner-frame.py \
            "$out/$case_name-banner-visible.png" "$out/$case_name-banner-window.xml"; then
            return
        fi
        sleep 1
    done
    echo 'The demo impression did not produce a visible banner' >&2
    return 1
}

# Android can assign the default network before DNS probes pass.
adb shell am force-stop com.android.sdksetup
adb shell cmd connectivity airplane-mode disable
adb shell svc wifi enable
validated_default_network() {
    adb shell dumpsys connectivity > "$out/online-network.txt"
    local network
    network=$(sed -nE 's/^Active default network: ([0-9]+).*/\1/p' "$out/online-network.txt")
    [[ -n "$network" ]] &&
        grep -F "network{$network} " "$out/online-network.txt" | grep -Eq '(^|[& ])IS_VALIDATED([& ;]|$)'
}
for ((attempt=0; attempt<30; attempt++)); do
    if validated_default_network; then break; fi
    sleep 1
done
if ! validated_default_network; then
    echo 'The emulator default network did not pass Android DNS and connectivity validation' >&2
    exit 1
fi

case_name=online
show_banner
online_pid=$(adb shell pidof -s "$package" | tr -d '\r')
adb shell input keyevent KEYCODE_HOME
wait_log 'RESULT background'
adb shell am start -W -n "$launcher" > "$out/resume-launch.txt"
[[ "$(adb shell pidof -s "$package" | tr -d '\r')" == "$online_pid" ]]
dump_window "$out/resumed-window.xml"
if grep -Fq 'text="Продолжить"' "$out/resumed-window.xml"; then
    echo 'Banner remained open after Home' >&2
    exit 1
fi
wait_room "$out/resumed.png"

case_name=restored
adb shell am force-stop "$package"
open_saved_room "$completed"
wait_log 'COLLECTIONEER_CAROUSEL_CHANGED 2'
if grep -Eq 'DEMO_REQUEST|DEMO_IMPRESSION|COLLECTIONEER_ITEM_PACKED ' "$out/restored.log"; then
    echo 'Restoring the order must not deliver the item or show the demo again' >&2
    exit 1
fi

case_name=dismiss
show_banner
wait_log 'COLLECTIONEER_GAMEPLAY_RESULT scale=100'
read -r dismiss_x dismiss_y <<< "$(python3 - "$out/dismiss-banner-window.xml" <<'PYTHON'
import re
import sys
import xml.etree.ElementTree as ET

for node in ET.parse(sys.argv[1]).iter("node"):
    if (node.get("text") == "Продолжить" and node.get("enabled") == "true"
            and node.get("clickable") == "true"):
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", node.attrib["bounds"]))
        print((x1 + x2) // 2, (y1 + y2) // 2)
        break
else:
    sys.exit("Continue button unavailable")
PYTHON
)"
adb shell input tap "$dismiss_x" "$dismiss_y"
wait_log 'RESULT dismissed'
dump_window "$out/dismiss-closed-window.xml"
if grep -Fq 'text="Продолжить"' "$out/dismiss-closed-window.xml"; then
    echo 'Banner remained open after Continue' >&2
    exit 1
fi
wait_room "$out/dismiss-closed.png"

case_name=control
seed_last_delivery
open_saved_room "$seeded" --ez demoProfileControl true
start_measurement
deliver_last_item
wait_log 'RESULT profile-control'
wait_log 'TRAFFIC after'
wait_log 'COLLECTIONEER_GAMEPLAY_RESULT scale=100'
wait_room "$out/control-after.png"
python3 - "$out/dismiss.log" "$out/control.log" <<'PYTHON' | tee "$out/frame-comparison.txt"
import re
import sys
from pathlib import Path

for scenario, filename, transition in zip(
    ("banner", "control"), sys.argv[1:], ("DEMO_IMPRESSION", "RESULT profile-control")
):
    log = Path(filename).read_text()
    start = log.index("COLLECTIONEER_GAMEPLAY_MEASURE scale=100")
    end = log.index("COLLECTIONEER_GAMEPLAY_RESULT scale=100")
    assert start < log.index(transition) < end, f"{scenario} transition was outside measurement"
    if scenario == "control":
        assert "DEMO_REQUEST" not in log and "DEMO_IMPRESSION" not in log
    result = re.match(
        r"COLLECTIONEER_GAMEPLAY_RESULT scale=100 p95 ([0-9.]+) мс\s+·\s+p99 ([0-9.]+) мс\s+·\s+(\d+) кадров",
        log[end:],
    )
    assert result is not None, f"{scenario} frame profile missing"
    p95, p99, frames = result.groups()
    assert 0 < float(p95) <= float(p99) and int(frames) > 0
    print(f"{scenario}: frames={frames} p95_ms={p95} p99_ms={p99}")
PYTHON

case_name=pending-input
seed_last_delivery
open_saved_room "$seeded" --ez demoDelayBeforeSdk true
deliver_last_item
wait_log 'DEMO_PENDING'
adb exec-out screencap -p > "$out/pending-input-before-tap.png"
adb shell input tap 60 40
wait_log 'COLLECTIONEER_GAMEPLAY_MEASURE scale=100'
wait_log 'RESULT input'
wait_log 'COLLECTIONEER_GAMEPLAY_RESULT scale=100'
if grep -Eq 'DEMO_REQUEST|DEMO_PRESENTED|DEMO_IMPRESSION' "$out/pending-input.log"; then
    echo 'Touch cancelled a pending banner but an SDK request or impression still followed' >&2
    exit 1
fi
wait_room "$out/pending-input-after.png"

case_name=offline
adb shell am force-stop com.android.sdksetup
adb shell cmd connectivity airplane-mode enable
adb shell svc wifi disable
adb shell svc data disable
for ((attempt=0; attempt<15; attempt++)); do
    adb shell dumpsys connectivity > "$out/offline-network.txt"
    if grep -Eq '^[[:space:]]*Active default network: none[[:space:]]*$' "$out/offline-network.txt"; then break; fi
    sleep 1
done
grep -Eq '^[[:space:]]*Active default network: none[[:space:]]*$' "$out/offline-network.txt"
seed_last_delivery
open_saved_room "$seeded"
deliver_last_item
wait_log 'RESULT offline'
if grep -Eq 'DEMO_REQUEST|DEMO_IMPRESSION' "$out/offline.log"; then
    echo 'The offline transition must skip the SDK request' >&2
    exit 1
fi
wait_room "$out/offline-after.png"

python3 ci/ads-game/network-deltas.py "$out/online.log" "$out/control.log" "$out/offline.log" | tee "$out/network-deltas.txt"
