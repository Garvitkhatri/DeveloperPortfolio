#!/bin/bash
# Author: Garvit Khatri (Roll No. 2601660023)
# Purpose: Print a formatted system information report.

echo "=================================================="
echo " SYSTEM INFORMATION REPORT"
echo " Name    : Garvit Khatri"
echo " Roll No : 2601660023"
echo " Date    : $(date)"
echo "=================================================="

echo
echo "--- CPU ---"
echo "Model : $(lscpu | awk -F: '/^Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Cores : $(nproc)"

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total : " $2 "\nUsed  : " $3}'

echo
echo "--- Top 3 Processes by CPU Usage ---"
ps -eo pid,user,%cpu,%mem,comm | head -n 1
ps -eo pid,user,%cpu,%mem,comm --no-headers | sort -k3 -nr | head -n 3

echo
echo "=================================================="
echo "Report generated successfully."
