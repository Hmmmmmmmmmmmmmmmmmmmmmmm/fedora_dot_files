#!/bin/bash

CACHE="/dev/shm/waybar-cpu-stat"

curr=$(grep '^cpu ' /proc/stat)
curr_idle=$(echo "$curr" | awk '{print $5}')
curr_total=$(echo "$curr" | awk '{for(i=2;i<=NF;i++) s+=$i; print s}')

if [ -f "$CACHE" ]; then
  read prev_total prev_idle < "$CACHE"
else
  echo "$curr_total $curr_idle" > "$CACHE"
  prev_total=$curr_total
  prev_idle=$curr_idle
fi

echo "$curr_total $curr_idle" > "$CACHE"

diff_total=$((curr_total - prev_total))
diff_idle=$((curr_idle - prev_idle))

if [ "$diff_total" -gt 0 ]; then
  usage=$(( (diff_total - diff_idle) * 100 / diff_total ))
else
  usage=0
fi

temp=$(cat /sys/class/thermal/thermal_zone1/temp 2>/dev/null || echo 0)
temp_c=$((temp / 1000))

freq=$(grep 'cpu MHz' /proc/cpuinfo | head -1 | awk '{printf "%.1f", $4/1000}')

load1=$(awk '{print $1}' /proc/loadavg)

if [ "$usage" -ge 95 ]; then
  class="critical"
elif [ "$usage" -ge 80 ]; then
  class="warning"
else
  class=""
fi

printf '{"text": " %s%%", "class": "%s", "alt": "CPU: %s%% @ %s GHz\nLoad: %s\nTemp: %s\\u00b0C"}\n' "$usage" "$class" "$usage" "$freq" "$load1" "$temp_c"
