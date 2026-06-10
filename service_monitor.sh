#!/bin/bash
# =============================================
# Script: service_monitor.sh
# Purpose: Check if services are running,
#          restart them if they are down
# Author: Arshaan Shaikh
# =============================================

SERVICES=("apache2" "ssh")
LOG_FILE="/home/ubuntu/bash-scripts/monitor.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "========================================="
echo "         SERVICE MONITOR REPORT          "
echo "========================================="
echo "Checked at: $DATE"
echo ""

for SERVICE in "${SERVICES[@]}"; do
    STATUS=$(systemctl is-active "$SERVICE")
    
    if [ "$STATUS" = "active" ]; then
        echo "✅ $SERVICE is RUNNING"
        echo "[$DATE] $SERVICE - RUNNING" >> "$LOG_FILE"
    else
        echo "❌ $SERVICE is DOWN — attempting restart..."
        sudo systemctl restart "$SERVICE"
        
        sleep 3
        
        NEW_STATUS=$(systemctl is-active "$SERVICE")
        if [ "$NEW_STATUS" = "active" ]; then
            echo "✅ $SERVICE restarted successfully!"
            echo "[$DATE] $SERVICE - RESTARTED SUCCESSFULLY" >> "$LOG_FILE"
        else
            echo "🚨 $SERVICE failed to restart!"
            echo "[$DATE] $SERVICE - RESTART FAILED" >> "$LOG_FILE"
        fi
    fi
done

echo ""
echo "📋 Recent log entries:"
tail -5 "$LOG_FILE" 2>/dev/null || echo "No log entries yet"
echo "========================================="
echo "         MONITOR CHECK COMPLETE          "
echo "========================================="
