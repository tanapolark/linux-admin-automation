#!/bin/bash

LOG_DIR="$HOME/project/guardian-stack/logs"
ARCHIVE_DIR="$LOG_DIR/archive"
DATE=$(date +%F)

# create archive folder
mkdir -p $ARCHIVE_DIR

# manage system_health.log
if [ -f "$LOG_DIR/system_health.log" ]; then
	mv "$LOG_DIR/system_health.log" "$ARCHIVE_DIR/system_health_$DATE.log"
	touch "$LOG_DIR/system_health.log"
	echo "System_health.log Archived"
else
	echo "Log file not found, skipping archive."
fi

# manage web_status.log

if [ -f "$LOG_DIR/web_status.log" ]; then
	mv "$LOG_DIR/web_status.log" "$ARCHIVE_DIR/web_status_$DATE.log"
	touch "$LOG_DIR/web_status.log"
	echo "web_status.log Archived"
else
	echo "Log file not found, skipping archive."
fi

