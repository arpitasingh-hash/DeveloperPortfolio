
#!/bin/bash
# Author: Arpita
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Arpita"
echo "Roll Number: 2601730094"
echo "Date: $(date)"
echo ""

echo "----------- CPU INFORMATION ------------"

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')

CPU_CORES=$(lscpu | awk -F: '
/Core\(s\) per socket/ {gsub(/ /, "", $2); cores=$2}
/Socket\(s\)/ {gsub(/ /, "", $2); sockets=$2}
END {print cores*sockets}')

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"
echo ""

echo "----------- MEMORY INFORMATION ---------"

free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""

echo "----------- TOP 3 PROCESSES ------------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
