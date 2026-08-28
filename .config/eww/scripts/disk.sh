#!/usr/bin/env bash
used=$(df -h / | awk 'NR==2 {print $3}')
total=$(df -h / | awk 'NR==2 {print $2}')
percent=$(df / | awk 'NR==2 {printf "%.0f", $3/$2 * 100}')
echo "{\"used\": \"$used\", \"total\": \"$total\", \"percent\": $percent}"
