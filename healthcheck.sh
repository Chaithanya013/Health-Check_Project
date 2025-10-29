#!/bin/bash

# ============================
# System Health Check Script
# ============================

LOG_FILE="healthlog.txt"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

echo "==============================================" >> $LOG_FILE
echo " System Health Report - $TIMESTAMP" >> $LOG_FILE
echo "==============================================" >> $LOG_FILE

# 1. System Date and Time
echo "System Date and Time: $(date)" >> $LOG_FILE

# 2. Uptime
echo -e "\nUptime:" >> $LOG_FILE
uptime >> $LOG_FILE

# 3. CPU Load
echo -e "\nCPU Load:" >> $LOG_FILE
top -bn1 | grep "load average" >> $LOG_FILE

# 4. Memory Usage
echo -e "\nMemory Usage (in MB):" >> $LOG_FILE
free -m >> $LOG_FILE

# 5. Disk Usage
echo -e "\nDisk Usage:" >> $LOG_FILE
df -h >> $LOG_FILE

# 6. Top 5 Memory Consuming Processes
echo -e "\nTop 5 Memory Consuming Processes:" >> $LOG_FILE
ps aux --sort=-%mem | head -n 6 >> $LOG_FILE

# 7. Check if services are running
echo -e "\nService Status Check:" >> $LOG_FILE
for service in nginx ssh; do
    if systemctl is-active --quiet $service; then
        echo "$service is running ✅" >> $LOG_FILE
    else
        echo "$service is NOT running ❌" >> $LOG_FILE
    fi
done

echo -e "\nHealth check completed successfully at $TIMESTAMP\n" >> $LOG_FILE
echo "--------------------------------------------------------------" >> $LOG_FILE
