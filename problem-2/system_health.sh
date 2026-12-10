
#!/bin/bash

# Linux System Health Monitor

echo "================================"
echo "       SYSTEM HEALTH REPORT"
echo "================================"

echo
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"

echo
echo "----- CPU LOAD -----"
uptime

echo
echo "----- MEMORY USAGE -----"
free -h

echo
echo "----- DISK USAGE -----"
df -h /

echo
echo "----- TOP 5 PROCESSES -----"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo
echo "================================"
echo "       REPORT COMPLETED"
echo "================================"
