#!/bin/bash

set -e

LOG_FILE='/var/log/system_monitor.log'

CPU_THRESHOLD=50
MEM_THRESHOLD=50
DISK_THRESHOLD=50

log() {
   echo "$(date):$1" >> $LOG_FILE
}

send_alert() {
    log "ALERT: $1"
}

cpu_usage=$(top -bn1 | grep '%Cpu(s)' | awk '{print 100 - $8}' | cut -d '.' -f1)
mem_usage=$(free | grep Mem | awk '{print ($3/$2)*100}' | cut -d '.' -f1)
disk_usage=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
process_count=$(ps -e | wc -l)

echo "=======$(date)=======" >> $LOG_FILE
echo "CPU Usage: ${cpu_usage}%" >> $LOG_FILE
echo "Memory Usage: ${mem_usage}%" >> $LOG_FILE
echo "Disk Usage: ${disk_usage}%" >> $LOG_FILE
echo "Running Processes: ${process_count}" >> $LOG_FILE
echo "--------------------------------------" >> $LOG_FILE

# If CPU is High
if [ $cpu_usage -gt $CPU_THRESHOLD ]; then
    send_alert "CPU usage is high: ${cpu_usage}%"
fi

# If Memory is High
if [ $mem_usage -gt $MEM_THRESHOLD ]; then
    send_alert "Memory usage is high: ${mem_usage}%"
fi

# If Disk is High
if [ $disk_usage -gt $DISK_THRESHOLD ]; then
    send_alert "Disk usage is high: ${disk_usage}%"
fi



