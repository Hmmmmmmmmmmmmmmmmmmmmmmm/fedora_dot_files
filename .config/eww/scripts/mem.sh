#!/usr/bin/env bash
total=$(free -g | awk '/^Mem:/ {print $2}')
used=$(free -g | awk '/^Mem:/ {print $3}')
percent=$(free | awk '/^Mem:/ {printf "%.0f", $3/$2 * 100}')
swap_used=$(free -g | awk '/^Swap:/ {print $3}')
swap_total=$(free -g | awk '/^Swap:/ {print $2}')
[ -z "$swap_total" ] && swap_total=0
[ -z "$swap_used" ] && swap_used=0
echo "{\"total\": $total, \"used\": $used, \"percent\": $percent, \"swap_used\": $swap_used, \"swap_total\": $swap_total}"
