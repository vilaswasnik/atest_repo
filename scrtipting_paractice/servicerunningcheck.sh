#!/bin/bash

SERVICE="$1"
LOG_FILE="/tmp/service-watch.log"

if [ -z "$SERVICE" ]; then
	echo "Usage: $0 <service-name>"
	exit 1
fi

if ! systemctl is-active --quiet "$SERVICE"; then
echo "$(date '+%Y-%m-%d %H:%M:%S') - Service '$SERVICE' was not running. Restarting..." >> "$LOG_FILE"
  systemctl restart "$SERVICE"
  echo "$(date '+%Y-%m-%d %H:%M:%S') - Service '$SERVICE' restarted." >> "$LOG_FILE"
fi
