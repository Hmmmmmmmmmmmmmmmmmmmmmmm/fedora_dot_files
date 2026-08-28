#!/usr/bin/env bash
if command -v nvidia-smi &>/dev/null; then
  usage=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null || echo 0)
  temp=$(nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits 2>/dev/null || echo 0)
  mem=$(nvidia-smi --query-gpu=memory.used --format=csv,noheader,nounits 2>/dev/null || echo 0)
  mem_total=$(nvidia-smi --query-gpu=memory.total --format=csv,noheader,nounits 2>/dev/null || echo 0)
  echo "{\"usage\": $usage, \"temp\": $temp, \"mem\": $mem, \"mem_total\": $mem_total}"
else
  echo "{\"usage\": 0, \"temp\": 0, \"mem\": 0, \"mem_total\": 0}"
fi
