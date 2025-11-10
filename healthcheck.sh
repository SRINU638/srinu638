#!/bin/bash
# ============================================
# System Health Check Script
# Author: <Your Name>
# Date: $(date)
# Description: Collects system health metrics
# ============================================

# Define log file with timestamp
LOG_FILE="healthlog_$(date +'%Y%m%d_%H%M%S').txt"

# Write header
echo "===========================================" >> "$LOG_FILE"
echo "        SYSTEM HEALTH CHECK REPORT          " >> "$LOG_FILE"
echo "===========================================" >> "$LOG_FILE"

# System date and time
echo -e "\n📅 Date and Time:" >> "$LOG_FILE"
date >> "$LOG_FILE"

# System uptime
echo -e "\n⏱️ Uptime:" >> "$LOG_FILE"
uptime -p >> "$LOG_FILE"

# CPU load
echo -e "\n🧠 CPU Load:" >> "$LOG_FILE"
uptime >> "$LOG_FILE"

# Memory usage
echo -e "\n💾 Memory Usage (MB):" >> "$LOG_FILE"
free -m >> "$LOG_FILE"

# Disk usage
echo -e "\n🗂️ Disk Usage:" >> "$LOG_FILE"
df -h >> "$LOG_FILE"

# Top 5 memory-consuming processes
echo -e "\n🔥 Top 5 Memory Consuming Processes:" >> "$LOG_FILE"
ps aux --sort=-%mem | head -n 6 >> "$LOG_FILE"

# Check if specific services are running
echo -e "\n🔍 Service Status:" >> "$LOG_FILE"
for service in nginx ssh; do
    if systemctl is-active --quiet "$service"; then
        echo "$service is running ✅" >> "$LOG_FILE"
    else
        echo "$service is NOT running ❌" >> "$LOG_FILE"
    fi
done

# Footer
echo -e "\n✅ Health check completed. Log saved to $LOG_FILE\n" >> "$LOG_FILE"

# Also show output in terminal
cat "$LOG_FILE"
