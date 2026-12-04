
#!/bin/bash

# ==========================================
# Linux System Monitoring Automation
# Project: Bash + Cron
# ==========================================

# Project directory
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

LOG_DIR="$BASE_DIR/logs"
REPORT_DIR="$BASE_DIR/reports"
CONFIG_FILE="$BASE_DIR/config/monitor.conf"

MAIN_LOG="$LOG_DIR/system_monitor.log"
ALERT_LOG="$LOG_DIR/alerts.log"
ERROR_LOG="$LOG_DIR/system_errors.log"
DAILY_REPORT="$REPORT_DIR/daily_report.log"

# Load configuration
source "$CONFIG_FILE"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# ==========================================
# CPU MONITORING
# ==========================================

read_cpu() {
    awk '/^cpu / {
        idle=$5
        total=0
        for (i=2; i<=NF; i++) total+=$i
        print total, idle
    }' /proc/stat
}

read -r TOTAL1 IDLE1 < <(read_cpu)
sleep 1
read -r TOTAL2 IDLE2 < <(read_cpu)

CPU_USAGE=$(awk -v t1="$TOTAL1" -v i1="$IDLE1" \
-v t2="$TOTAL2" -v i2="$IDLE2" \
'BEGIN {
    dt=t2-t1
    di=i2-i1
    if (dt > 0)
        printf "%.2f", (dt-di)*100/dt
    else
        print "0.00"
}')

# ==========================================
# MEMORY MONITORING
# ==========================================

MEMORY_USAGE=$(free | awk '/^Mem:/ {
    if ($2 > 0)
        printf "%.2f", $3/$2*100
    else
        print "0.00"
}')

# ==========================================
# DISK MONITORING
# ==========================================

DISK_USAGE=$(df -P / | awk 'NR==2 {
    gsub("%", "", $5)
    print $5
}')

# SYSTEM UPTIME
# ==========================================

SYSTEM_UPTIME=$(uptime -p)

# ==========================================
# TOP PROCESSES
# ==========================================

TOP_PROCESSES=$(ps -eo pid,comm,%cpu,%mem \
--sort=-%cpu | head -6)

# ==========================================
# SAVE MONITORING REPORT
# ==========================================

{
    echo "=========================================="
    echo "SYSTEM MONITORING REPORT"
    echo "Date: $TIMESTAMP"
    echo "=========================================="

    echo "CPU Usage: $CPU_USAGE%"
    echo "Memory Usage: $MEMORY_USAGE%"
    echo "Disk Usage: $DISK_USAGE%"
    echo "System Uptime: $SYSTEM_UPTIME"

    echo
    echo "TOP CPU PROCESSES:"
    echo "$TOP_PROCESSES"

    echo
} >> "$MAIN_LOG"

# ==========================================
# CHECK ALERTS
# ==========================================

if awk -v u="$CPU_USAGE" -v t="$CPU_THRESHOLD" \
'BEGIN {exit !(u > t)}'; then
    echo "[$TIMESTAMP] WARNING: High CPU Usage: $CPU_USAGE%" \
    >> "$ALERT_LOG"
fi

if awk -v u="$MEMORY_USAGE" -v t="$MEMORY_THRESHOLD" \
'BEGIN {exit !(u > t)}'; then
    echo "[$TIMESTAMP] WARNING: High Memory Usage: $MEMORY_USAGE%" \
    >> "$ALERT_LOG"
fi

if [[ "$DISK_USAGE" =~ ^[0-9]+$ ]] && \
   [[ "$DISK_THRESHOLD" =~ ^[0-9]+$ ]] && \
   [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "[$TIMESTAMP] WARNING: High Disk Usage: $DISK_USAGE%" \
    >> "$ALERT_LOG"
fi

# ==========================================
# SYSTEM ERROR LOGS
# ==========================================

{
    echo "[$TIMESTAMP] Recent system errors:"
    journalctl -p err -n 10 --no-pager 2>/dev/null \
    || echo "System journal not accessible"
    echo
} >> "$ERROR_LOG"

# ==========================================
# DAILY REPORT
# ==========================================

{
    echo "[$TIMESTAMP] CPU: $CPU_USAGE% | RAM: $MEMORY_USAGE% | DISK: $DISK_USAGE%"
} >> "$DAILY_REPORT"

echo "Monitoring completed successfully!"
echo "CPU: $CPU_USAGE%"
echo "Memory: $MEMORY_USAGE%"
echo "Disk: $DISK_USAGE%"
echo "Logs saved in: $LOG_DIR"
