#!/usr/bin/env bash
set -Eeuo pipefail

output="$ADS_GAME_OUTPUT"
trap 'adb logcat -d > "$output/logcat.txt" || true' EXIT
adb shell wm size 540x960
adb shell wm density 160
adb shell settings put secure immersive_mode_confirmations confirmed
adb logcat -c
adb install --no-incremental "$ADS_GAME_APK"
adb shell am start -W -n "$ADS_GAME_PACKAGE/com.godot.game.GodotAppLauncher" |
    tee "$output/launch.txt"
grep -Eq '^LaunchState: COLD[[:space:]]*$' "$output/launch.txt"
for ((attempt=0; attempt<45; attempt++)); do
    adb logcat -d > "$output/cold.log"
    if grep -Fq 'COLLECTIONEER_ADS_BRIDGE_READY' "$output/cold.log" &&
        grep -Fq 'COLLECTIONEER_START_MENU_READY' "$output/cold.log"; then
        adb exec-out screencap -p > "$output/menu.png"
        if /usr/bin/python3 ci/frame_ready.py menu "$output/menu.png"; then
            break
        fi
    fi
    if (( attempt == 44 )); then
        echo 'Android ad variant did not show the menu with its bridge registered' >&2
        exit 1
    fi
    sleep 1
done
if grep -E 'CollectioneerDemoAds.*(DEMO_REQUEST|DEMO_IMPRESSION|RESULT)' "$output/cold.log"; then
    echo 'The ad bridge ran before an order completed' >&2
    exit 1
fi

if [[ -f ci/ads-game/smoke.sh ]]; then
    bash ci/ads-game/smoke.sh
fi
