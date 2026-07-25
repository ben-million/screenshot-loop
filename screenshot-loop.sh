#!/bin/bash
#
# screenshot-loop.sh — screenshot, press Right Arrow, repeat until Ctrl+C.
#
# Usage:
#   ./screenshot-loop.sh [delay_seconds] [output_dir]
#
# Examples:
#   ./screenshot-loop.sh                 # 1.5s delay, saves to ./screenshots-<timestamp>
#   ./screenshot-loop.sh 3               # 3s delay
#   ./screenshot-loop.sh 2 ~/Desktop/deck
#
# Notes:
#   - Focus the window you want captured during the 5-second countdown.
#     The arrow key goes to whatever app is frontmost.
#   - Stop with Ctrl+C (Cmd+C copies text; Ctrl+C is the terminal interrupt).

set -u

DELAY="${1:-1.5}"
OUTDIR="${2:-./screenshots-$(date +%Y%m%d-%H%M%S)}"
COUNTDOWN=5

mkdir -p "$OUTDIR"

count=0

cleanup() {
  echo ""
  echo "Stopped. Captured $count screenshot(s) in: $OUTDIR"
  exit 0
}
trap cleanup INT TERM

echo "Saving to: $OUTDIR"
echo "Delay between steps: ${DELAY}s"
echo ""
echo "Click the window you want to capture NOW..."
for ((i = COUNTDOWN; i > 0; i--)); do
  printf "\r  starting in %d... " "$i"
  sleep 1
done
printf "\r  go!                \n\n"

while true; do
  count=$((count + 1))
  file="$OUTDIR/$(printf '%04d' "$count").png"

  # -x = no shutter sound. Add -R x,y,w,h to capture a region instead.
  screencapture -x "$file"
  printf "\r[%d] %s" "$count" "$file"

  sleep "$DELAY"

  # key code 124 = Right Arrow, sent to the frontmost application.
  osascript -e 'tell application "System Events" to key code 124'

  sleep "$DELAY"
done
