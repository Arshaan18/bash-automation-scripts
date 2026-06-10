#!/bin/bash
# =============================================
# Script: system_info.sh
# Purpose: Display complete server information
# Author: Arshaan Shaikh
# =============================================

echo "========================================="
echo "         SYSTEM INFORMATION REPORT       "
echo "========================================="
echo ""

# Basic Info
echo "🖥️  BASIC INFORMATION:"
echo "   Hostname:      $(hostname)"
echo "   OS:            $(lsb_release -d | cut -f2)"
echo "   Kernel:        $(uname -r)"
echo "   Architecture:  $(uname -m)"
echo "   Date/Time:     $(date)"
echo ""

# CPU Info
echo "⚙️  CPU INFORMATION:"
echo "   Model:         $(grep 'model name' /proc/cpuinfo | head -1 | cut -d: -f2 | xargs)"
echo "   Cores:         $(nproc)"
echo "   Load Average:  $(uptime | awk -F'load average:' '{print $2}')"
echo ""

# Memory Info
echo "💾 MEMORY INFORMATION:"
free -h | awk 'NR==2{printf "   Total: %s | Used: %s | Free: %s\n", $2, $3, $4}'
echo ""

# Disk Info
echo "💿 DISK INFORMATION:"
df -h | grep -v tmpfs | awk 'NR>1{printf "   %-20s Total: %-8s Used: %-8s Free: %-8s Usage: %s\n", $6, $2, $3, $4, $5}'
echo ""

# Network Info
echo "🌐 NETWORK INFORMATION:"
echo "   Public IP:     $(curl -s ifconfig.me 2>/dev/null || echo 'N/A')"
echo "   Private IP:    $(hostname -I | awk '{print $1}')"
echo "   Open Ports:    $(ss -tlnp | grep LISTEN | awk '{print $4}' | cut -d: -f2 | tr '\n' ', ')"
echo ""

# Running Services
echo "⚙️  RUNNING SERVICES:"
systemctl list-units --type=service --state=running --no-pager --no-legend | awk '{print "   ✅ " $1}' | head -10
echo ""

# Last Logins
echo "👤 LAST 3 LOGINS:"
last -3 | head -3 | awk '{print "   " $0}'
echo ""

echo "========================================="
echo "      SYSTEM INFO REPORT COMPLETE        "
echo "========================================="
