#!/bin/bash
# Simple system information script

echo "=== System Information ===="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Current User: $(whoami)"
echo "Disk Usage:"
df -h | grep -E '^/dev'
echo ""
echo "Memory Info:"
free -h | grep Mem
echo ""
echo "Script completed!"
