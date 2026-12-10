#!/bin/bash

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

echo "================================"
echo "     SYSTEM HEALTH MONITOR"
echo "================================"

echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo
# CPU Monitoring

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{
    for (i=1; i<=NF; i++) {
        if ($i ~ /id/) {
            gsub(/[^0-9.]/, "", $i)
            print $i
            exit
        }
    }
}')

CPU_USAGE=$(awk -v idle="$CPU_IDLE" 'BEGIN {printf "%.0f", 100-idle}')
echo "CPU Usage: $CPU_USAGE%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "ALERT: High CPU usage!"
else
    echo "CPU Status: Normal"
fi

echo
# Memory Monitoring

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: $MEMORY_USAGE%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    echo "ALERT: High memory usage!"
else
    echo "Memory Status: Normal"
fi

echo
# Disk Monitoring

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: High disk usage!"
else
    echo "Disk Status: Normal"
fi

echo
# Process Monitoring

PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESS_COUNT"
