#!/usr/bin/env bash
if ! command -v mpc &>/dev/null; then
  echo '{"state": "stop", "title": "", "artist": "", "elapsed": 0, "duration": 100, "percent": 0, "queue": 0}'
  exit 0
fi

status=$(mpc status 2>/dev/null)
if [ $? -ne 0 ]; then
  echo '{"state": "stop", "title": "", "artist": "", "elapsed": 0, "duration": 100, "percent": 0, "queue": 0}'
  exit 0
fi

state=$(mpc status 2>/dev/null | awk 'NR==2 {print $1}')
title=$(mpc current 2>/dev/null)
artist=$(mpc current -f "%artist%" 2>/dev/null)
queue=$(mpc queue 2>/dev/null | wc -l)

elapsed=0
duration=100
percent=0
if [ "$state" = "[playing]" ] || [ "$state" = "[paused]" ]; then
  elapsed=$(mpc status 2>/dev/null | awk 'NR==2 {print $3}' | cut -d'/' -f1)
  duration=$(mpc status 2>/dev/null | awk 'NR==2 {print $3}' | cut -d'/' -f2)
  # Convert to seconds
  IFS=: read -r m s <<< "$elapsed"
  elapsed=$((m*60 + s))
  IFS=: read -r m s <<< "$duration"
  duration=$((m*60 + s))
  [ "$duration" -gt 0 ] && percent=$((elapsed * 100 / duration))
fi

case "$state" in
  "[playing]") state_str="play" ;;
  "[paused]")  state_str="pause" ;;
  *)           state_str="stop" ;;
esac

echo "{\"state\": \"$state_str\", \"title\": \"${title:-}\", \"artist\": \"${artist:-}\", \"elapsed\": $elapsed, \"duration\": $duration, \"percent\": $percent, \"queue\": $queue}"
