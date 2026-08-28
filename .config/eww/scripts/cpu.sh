#!/usr/bin/env bash
usage=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4 + $6)}')
temp=$(sensors 2>/dev/null | grep -m1 "Package" | awk '{print int(gensub(/[^0-9]/, "", "g", $4))}')
[ -z "$temp" ] && temp=$(sensors 2>/dev/null | grep "Core 0" | awk '{print int(gensub(/[^0-9]/, "", "g", $3))}')
[ -z "$temp" ] && temp=0
echo "{\"usage\": $usage, \"temp\": $temp}"
