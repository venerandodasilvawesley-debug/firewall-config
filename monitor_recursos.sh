#!/bin/bash
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1 | cut -d',' -f1)
RAM=$(free | grep Mem | awk '{printf "%.0f", $3/$2 * 100}')
LOG="/home/wesley/monitor.log"

if (( $(echo "$CPU > 80" | bc -l) )); then
    echo "$(date): ⚠️ CPU ALTA: ${CPU}%" >> $LOG
fi
if [ "$RAM" -gt 90 ]; then
    echo "$(date): ⚠️ RAM ALTA: ${RAM}%" >> $LOG
fi
