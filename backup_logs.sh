#!/usr/bin/env bash
set -euo pipefail

LOG_DIR="$HOME/app_logs"
BACKUP_DIR="$HOME/log_backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE="$BACKUP_DIR/logs_${TIMESTAMP}.tar.gz"

mkdir -p "$LOG_DIR" "$BACKUP_DIR"

echo "[$TIMESTAMP] Automated log check completed." >> "$LOG_DIR/system.log"
chmod 640 "$LOG_DIR/system.log"

tar -czf "$ARCHIVE" -C "$LOG_DIR" .
echo "Log backup created successfully: $ARCHIVE"

