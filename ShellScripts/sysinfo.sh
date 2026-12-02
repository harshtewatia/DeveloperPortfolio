#!/bin/bash
# Author: Harsh Tewatia

echo "===== SYSTEM INFORMATION REPORT ====="
echo "Name: Harsh Tewatia"
echo "Roll Number: 2601730347"
echo "Date: $(date)"

echo "----- CPU Information -----"
lscpu | grep "Model name"
echo "CPU Cores: $(lscpu | awk '/^Core\(s\) per socket:/ {print $NF}')"
echo "Logical CPUs: $(nproc)"

echo "----- Memory Information -----"
free -h | awk '/^Mem:/ {print "Total RAM:", $2, "Used RAM:", $3}'

echo "----- Top 3 CPU Processes -----"
ps -eo pid,comm,%cpu --no-headers | sort -k3 -nr | head -3

echo "Report generated successfully."
