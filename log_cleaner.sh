#!/bin/bash
# =============================================
# Script: log_cleaner.sh
# Purpose: Clean old log files to free disk space
# Author: Arshaan Shaikh
# =============================================

LOG_DIR="/var/log"
DAYS_OLD=7
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "========================================="
echo "           LOG CLEANER SCRIPT            "
echo "========================================="
echo "Started at: $DATE"
echo "Scanning: $LOG_DIR"
echo "Removing logs older than: $DAYS_OLD days"
echo "-----------------------------------------"

BEFORE=$(df -h / | awk 'NR==2{print $5}')
echo ""
echo "Disk usage BEFORE cleaning: $BEFORE"

echo ""
echo "Log files older than $DAYS_OLD days:"
COUNT=$(find "$LOG_DIR" -name "*.log" -mtime +$DAYS_OLD 2>/dev/null | wc -l)
find "$LOG_DIR" -name "*.log" -mtime +$DAYS_OLD 2>/dev/null | head -10

if [ "$COUNT" -eq 0 ]; then
    echo "No old log files found"
else
    echo "Found $COUNT old log file(s)"
fi

echo ""
echo "Cleaning old compressed logs..."
GZIP_COUNT=$(find "$LOG_DIR" -name "*.gz" -mtime +$DAYS_OLD 2>/dev/null | wc -l)
sudo find "$LOG_DIR" -name "*.gz" -mtime +$DAYS_OLD -delete 2>/dev/null
echo "Removed $GZIP_COUNT compressed log file(s)"

echo ""
echo "Cleaning rotated logs older than $DAYS_OLD days..."
sudo find "$LOG_DIR" -name "*.log.*" -mtime +$DAYS_OLD -delete 2>/dev/null
echo "Done"

AFTER=$(df -h / | awk 'NR==2{print $5}')
echo ""
echo "Disk usage AFTER cleaning: $AFTER"

echo ""
echo "========================================="
echo "         LOG CLEANING COMPLETE           "
echo "========================================="
