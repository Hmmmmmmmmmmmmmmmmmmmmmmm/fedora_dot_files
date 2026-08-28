#!/usr/bin/env bash
iface=$(ip route get 1 2>/dev/null | awk '{print $5; exit}')
[ -z "$iface" ] && iface="lo"
rx1=$(cat /sys/class/net/"$iface"/statistics/rx_bytes 2>/dev/null || echo 0)
tx1=$(cat /sys/class/net/"$iface"/statistics/tx_bytes 2>/dev/null || echo 0)
sleep 1
rx2=$(cat /sys/class/net/"$iface"/statistics/rx_bytes 2>/dev/null || echo 0)
tx2=$(cat /sys/class/net/"$iface"/statistics/tx_bytes 2>/dev/null || echo 0)
rx_speed=$(( (rx2 - rx1) / 1024 ))
tx_speed=$(( (tx2 - tx1) / 1024 ))
echo "{\"down\": $rx_speed, \"up\": $tx_speed, \"iface\": \"$iface\"}"
