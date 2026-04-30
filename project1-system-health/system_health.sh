#!/bin/bash

# Project 1 - System Health Monitor
# Author: Anupama Sharma
# Date: 2026

echo "================================"
echo "   SYSTEM HEALTH MONITOR"
echo "================================"

# CPU Usage
echo ""
echo "CPU USAGE:"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Used: " $2 "%"}'

# Memory Usage
echo ""
echo "MEMORY USAGE:"
free -h | awk 'NR==2{print "Total: " $2 "  Used: " $3 "  Free: " $4}'

# Disk Usage
echo ""
echo "DISK USAGE:"
df -h / | awk 'NR==2{print "Total: " $2 "  Used: " $3 "  Free: " $4 "  Usage: " $5}'

# Alert System
echo ""
echo "ALERTS:"
DISK=$(df / | awk 'NR==2{print $5}' | tr -d '%')
if [ $DISK -gt 80 ]; then
    echo "WARNING: Disk usage is high: $DISK%"
else
    echo "Disk usage is normal: $DISK%"
fi

echo ""
echo "================================"
echo "   HEALTH CHECK COMPLETE"
echo "================================"
:wq!

