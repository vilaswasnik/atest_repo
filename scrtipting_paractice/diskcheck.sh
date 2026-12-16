#!/bin/bash
#df -h / --output=pcent | tail -1 | tr -d '%'
USAGE=$(df -h / --output=pcent | tail -1 | tr -d '%')
if [ $USAGE -gt 50 ]
then 
	echo "WARNING: disk usage is above 80% hai"
else
	echo "Disk usage is OK"
fi

