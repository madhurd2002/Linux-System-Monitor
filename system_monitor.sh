#!/bin/bash

set -e

LOG_FILE='/var/log/system_monitor.log'
ALERT_EMAIL="madhur-dukhande"

CPU_THRESHOLD=50
MEM_THRESHOLD=50
DISK_THRESHOLD=50

log() {
   echo "$(date):$1" >> $LOG_FILE
}

send_email_alert() {
    local subject=$1
    local message=$2

    #log the alert
    log "ALERT: $subject - $message"

    #send email
    echo "$message" | mail -s "$subject" "$ALERT_EMAIL"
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
    send_email_alert "High CPU usage Alert" "CPU usage is high: ${cpu_usage}% on $(hostname) at $(date)"
fi

# If Memory is High
if [ $mem_usage -gt $MEM_THRESHOLD ]; then
    send_email_alert "High Memory usage Alert" "Memory usage is high: ${mem_usage}% on $(hostname) at $(date) "
fi

# If Disk is High
if [ $disk_usage -gt $DISK_THRESHOLD ]; then
    send_email_alert "High Disk Usage Alert" "Disk usage is high: ${disk_usage}% on $(hostname) at $(date) "
fi



