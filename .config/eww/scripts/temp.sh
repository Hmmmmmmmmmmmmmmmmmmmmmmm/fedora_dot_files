#!/usr/bin/env bash
cpu=$(sensors 2>/dev/null | grep -m1 "Package" | awk '{print int(gensub(/[^0-9]/, "", "g", $4))}')
[ -z "$cpu" ] && cpu=0
gpu=0
command -v nvidia-smi &>/dev/null && gpu=$(nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits 2>/dev/null || echo 0)
nvme=$(sensors 2>/dev/null | grep -m1 "NVMe" | awk '{print int(gensub(/[^0-9]/, "", "g", $2))}')
[ -z "$nvme" ] && nvme=0
echo "{\"cpu\": $cpu, \"gpu\": $gpu, \"nvme\": $nvme}"
