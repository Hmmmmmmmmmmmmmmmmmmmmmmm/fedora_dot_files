#!/bin/bash

BAR_LENGTH=8
MAX_TITLE=35
FILLED="▰"
EMPTY="▱"

truncate() {
  local str="$1" max="$2"
  if [ ${#str} -gt "$max" ]; then
    echo "${str:0:$((max-3))}..."
  else
    echo "$str"
  fi
}

get_playerctl_info() {
  local status title artist pos length bars

  status=$(playerctl status 2>/dev/null) || return 1
  title=$(playerctl metadata title 2>/dev/null) || title=""
  artist=$(playerctl metadata artist 2>/dev/null) || artist=""
  pos=$(playerctl position 2>/dev/null | cut -d. -f1) || pos=0
  length=$(playerctl metadata mpris:length 2>/dev/null | awk '{printf "%d", $1/1000000}') || length=0

  if [ -n "$title" ]; then
    if [ -n "$artist" ]; then
      text=$(truncate "${title} - ${artist}" $MAX_TITLE)
    else
      text=$(truncate "${title}" $MAX_TITLE)
    fi
  else
    text="No track"
  fi

  if [ "$length" -gt 0 ] && [ "$pos" -le "$length" ]; then
    local filled_count=$((pos * BAR_LENGTH / length))
    [ "$filled_count" -gt "$BAR_LENGTH" ] && filled_count=$BAR_LENGTH
    local empty_count=$((BAR_LENGTH - filled_count))
    local bars=""
    for ((i=0; i<filled_count; i++)); do bars+="$FILLED"; done
    for ((i=0; i<empty_count; i++)); do bars+="$EMPTY"; done
    text="${text} ${bars}"
  fi

  if [ "$status" = "Playing" ]; then
    class="playing"
    icon="▶"
  else
    class="paused"
    icon="⏸"
  fi

  tooltip="${title} - ${artist}\n"
  tooltip+="Status: ${status}\n"
  tooltip+="───\n"
  tooltip+="Left Click: Play/Pause\n"
  tooltip+="Right Click: Next\n"
  tooltip+="Middle Click: Previous"

  printf '{"text": "%s  %s", "tooltip": "%s", "class": "%s"}\n' "$icon" "$text" "$tooltip" "$class"
  return 0
}

get_mpd_info() {
  local status title artist pos length bars

  status=$(mpc status 2>/dev/null | head -2 | tail -1 | grep -oP '^\S+') || return 1
  title=$(mpc current -f "%title%" 2>/dev/null) || title=""
  artist=$(mpc current -f "%artist%" 2>/dev/null) || artist=""

  if [ -z "$title" ] && [ -z "$artist" ]; then
    echo '{"text": "  ♫  MPD idle", "tooltip": "MPD: No track\n───\nLeft Click: Play/Pause\nRight Click: Next\nMiddle Click: Previous", "class": "paused"}'
    return 0
  fi

  if [ -n "$artist" ]; then
    text=$(truncate "${title} - ${artist}" $MAX_TITLE)
  else
    text=$(truncate "${title}" $MAX_TITLE)
  fi

  if command -v mpc >/dev/null 2>&1; then
    local elapsed total
    elapsed=$(mpc status 2>/dev/null | head -2 | tail -1 | grep -oP '\(\d+%\)' | tr -d '()%')
    if [ -n "$elapsed" ]; then
      local filled_count=$((elapsed * BAR_LENGTH / 100))
      [ "$filled_count" -gt "$BAR_LENGTH" ] && filled_count=$BAR_LENGTH
      local empty_count=$((BAR_LENGTH - filled_count))
      local bars=""
      for ((i=0; i<filled_count; i++)); do bars+="$FILLED"; done
      for ((i=0; i<empty_count; i++)); do bars+="$EMPTY"; done
      text="${text} ${bars}"
    fi
  fi

  if echo "$status" | grep -q "playing"; then
    class="playing"
    icon="▶"
  else
    class="paused"
    icon="⏸"
  fi

  tooltip="${title} - ${artist}\n"
  tooltip+="Status: MPD ${status}\n"
  tooltip+="───\n"
  tooltip+="Left Click: Play/Pause\n"
  tooltip+="Right Click: Next\n"
  tooltip+="Middle Click: Previous"

  printf '{"text": "%s  %s", "tooltip": "%s", "class": "%s"}\n' "$icon" "$text" "$tooltip" "$class"
  return 0
}

get_playerctl_info || get_mpd_info || echo '{"text": "  ♫  No player", "tooltip": "No active media player\n───\nStart a player (Spotify, MPD, etc.)", "class": "idle"}'
