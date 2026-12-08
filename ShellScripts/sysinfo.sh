#!/usr/bin/env bash
# Author: Ansh Verma (Roll No: 2601010051, Section A)

echo "=================================================="
echo "Name: Ansh Verma | Roll No: 2601010051 | Date: $8/12/2026"
echo "=================================================="

CPU_MODEL=$(sysctl -n machdep.cpu.brand_string 2>/dev/null || lscpu 2>/dev/null | awk -F: '/Model name/ {print $2; exit}' | xargs)
CPU_CORES=$(sysctl -n hw.ncpu 2>/dev/null || nproc 2>/dev/null)
echo "CPU Model: ${CPU_MODEL:-N/A}"
echo "CPU Cores: ${CPU_CORES:-N/A}"

if command -v free >/dev/null 2>&1; then
  free -h | awk '/^Mem:/ {print "Total Memory: " $2 " | Used Memory: " $3}'
else
  PAGE_SIZE=$(pagesize)
  TOTAL_BYTES=$(sysctl -n hw.memsize)
  FREE_PAGES=$(vm_stat | awk '/Pages free/ {gsub(/\./,"",$3); print $3}')
  INACTIVE_PAGES=$(vm_stat | awk '/Pages inactive/ {gsub(/\./,"",$3); print $3}')
  AVAIL_BYTES=$(( (FREE_PAGES + INACTIVE_PAGES) * PAGE_SIZE ))
  USED_BYTES=$(( TOTAL_BYTES - AVAIL_BYTES ))
  awk -v t="$TOTAL_BYTES" -v u="$USED_BYTES" 'BEGIN {
    printf "Total Memory: %.2f GB | Used Memory: %.2f GB\n", t/1073741824, u/1073741824
  }'
fi

echo "Top 3 Processes by CPU Usage:"
ps -Ao pid,comm,%cpu -r | head -n 4

echo "=================================================="
echo "Report generated successfully."
