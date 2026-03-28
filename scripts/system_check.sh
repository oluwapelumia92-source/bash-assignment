#!/bin/bash
# Create logs folder
LOG_DIR="logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/system_report_$(date +%Y-%m-%d).log"

LOG_FILE="$LOG_DIR/system_report_$(date +%Y-%m-%d).log"

#Function to log messages

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

error_exit() {
  echo "Error: $1"
  log "ERROR: $1"
  exit 1
}

echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"

if disk_usage=$(df -h 2>/dev/null); then
  echo "$disk_usage"
  log "Disk Usage Saved"
else
  echo "The command got an error"
  log "Disk Usage Error"
fi

echo "+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"

if free_disk=$(free -m 2>/dev/null); then
  echo "$free_disk"
  log "Disk Usage Saved"
else
  echo "The command got an error"
  log "Disk Usage Error"
fi

echo "+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"

if uptime=$(uptime 2>/dev/null); then
  echo "$disk_usage"
  log "Disk Usage Saved"
else
  echo "The command got an error"
  log "Disk Usage Error"
fi

echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"

df -h | awk 'NR>1 {print $5, $1}' | while read usage partition; do
  usage=${usage%\%}

  if [ "$usage" -ge 80 ]; then
    echo "WARNING: $partition is at $usage%"
  fi
done

echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"

ps aux | tail -n +2 | wc -l

echo "+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"

ps aux --sort=-%mem | head -n 6