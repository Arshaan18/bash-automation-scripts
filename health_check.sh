#!/bin/bash
# =============================================
# Script: health_check.sh
# Purpose: Check server health — CPU, Memory, Disk
# Author: Arshaan Shaikh
# =============================================

echo "========================================="
echo "       SERVER HEALTH CHECK REPORT        "
echo "========================================="
echo "Date & Time: $(date)"
echo "Hostname: $(hostname)"
echo "-----------------------------------------"

# CPU Usage
echo ""
echo "📊 CPU USAGE:"
top -bn1 | grep "Cpu(s)" | awk '{print "   CPU Used: " $2 "%"}'

# Memory Usage
echo ""
echo "💾 MEMORY USAGE:"
free -h | awk 'NR==2{printf "   Total: %s | Used: %s | Free: %s | Usage: %.2f%%\n", $2, $3, $4, $3/$2*100}'

# Disk Usage
echo ""
echo "💿 DISK USAGE:"
df -h | awk '$NF=="/"{printf "   Total: %s | Used: %s | Free: %s | Usage: %s\n", $2, $3, $4, $5}'

# System Uptime
echo ""
echo "⏱️  SYSTEM UPTIME:"
uptime -p | awk '{print "   " $0}'

# Top 5 processes by CPU
echo ""
echo "🔥 TOP 5 PROCESSES BY CPU:"
ps aux --sort=-%cpu | head -6 | tail -5 | awk '{printf "   %-20s CPU: %s%%\n", $11, $3}'

echo ""
echo "========================================="
echo "         HEALTH CHECK COMPLETE           "
echo "========================================="
