# Linux System Monitoring Script

A bash script that monitors CPU, Memory, Disk usage, and running processes.
It logs system performance and alerts when usage exceeds thresholds.

# Features
- Monitors:
  - CPU Usage
  - Memory Usage
  - Disk Usage
  - Running Processes
- Logs data to `/var/log/system_monitor.log`
- Sends email alerts to the local Linux mailbox
- Automates execution using crontab
