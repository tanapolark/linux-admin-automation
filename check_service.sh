#!/bin/bash

SERVICE="cron"
LOG_FILE="$HOME/project/guardian-stack/logs/service_monitor.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")

if pgrep -x  $SERVICE > /dev/null 
then
	echo "$DATE | $SERVICE is running fine"
else
	echo "$DATE | ALERT: $SERVICE is down. Attempted to reboot" >> "$LOG_FILE"
	sudo service $SERVICE restart

	if pgrep -x  $SERVICE > /dev/null 
	then
		echo "$DATE | $SERVICE has been restarted" >> "$LOG_FILE"
	fi
fi
