#!/bin/bash
# Captures the app's screens: capture.sh <ios|android> <device id> <raw folder name>
# Runs tool/store_shots.dart, so use a simulator or emulator, not your phone.
set -u
cd "$(dirname "$0")/../.."
kind=$1 id=$2 out="store_assets/source/raw/$3"
mkdir -p "$out"
fifo=$(mktemp -u); mkfifo "$fifo"
flutter run -d "$id" -t tool/store_shots.dart > "$fifo" 2>&1 < /dev/null &
pid=$!
while IFS= read -r line; do
  case "$line" in
    *"SHOTS DONE"*) echo done; break ;;
    *"SHOT "*)
      name=$(echo "${line##*SHOT }" | tr -cd 'a-z_')
      if [ "$kind" = ios ]; then
        xcrun simctl io "$id" screenshot "$out/$name.png" > /dev/null 2>&1
      else
        adb -s "$id" exec-out screencap -p > "$out/$name.png"
      fi
      echo "$name" ;;
    *rror*|*xception*) echo "$line" ;;
  esac
done < "$fifo"
kill "$pid" 2> /dev/null
rm -f "$fifo"
