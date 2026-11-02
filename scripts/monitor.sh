#!/bin/bash
# Quick CPU and disk usage report.
echo "== CPU load (1, 5, 15 min) =="
uptime | awk -F'load average:' '{print $2}'
echo
echo "== Disk usage =="
df -h --output=source,size,used,avail,pcent / | column -t
echo
echo "== Memory =="
free -h
