#!/bin/bash

TRESHOLD=80
LOG_FILE="$HOME/project/guardian-stack/logs/system_report.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")

USAGE=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')

if [ "$USAGE" -gt "$TRESHOLD" ]
then
	echo "$DATE | ALEART: Disk usage is at $USAGE% (Exceeds $TRESHOLD%)." >> $LOG_FILE
	echo "$DATE | Running log cleanup..." >> $LOG_FILE

	/bin/bash $HOME/project/guardian-stack/logs/manage_logs.sh

	echo "$DATE | Clean up completed." >> $LOG_FILE

else

	echo "$DATE | Disk usage is normal at $USAGE"

fi

