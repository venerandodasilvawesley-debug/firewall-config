#!/bin/bash
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1 | cut -d',' -f1)
RAM=$(free | grep Mem | awk '{printf "%.0f", $3/$2 * 100}')
LOG="/home/wesley/monitor.log"
DISPLAY="${DISPLAY:-:0}"
DBUS_SESSION=$(cat /proc/$(pgrep -u "$USER" gnome-session | head -1)/environ 2>/dev/null | tr '\0' '\n' | grep DBUS_SESSION_BUS_ADDRESS | cut -d= -f2-)

alerta() {
    local msg="$1"
    echo "$(date): $msg" >> "$LOG"
    DISPLAY="$DISPLAY" DBUS_SESSION_BUS_ADDRESS="$DBUS_SESSION" notify-send "⚠️ Monitor de Recursos" "$msg" --urgency=critical 2>/dev/null
}

if (( $(echo "$CPU > 80" | bc -l) )); then
    alerta "CPU ALTA: ${CPU}%"
fi
if [ "$RAM" -gt 90 ]; then
    alerta "RAM ALTA: ${RAM}%"
fi
