#!/bin/bash

# Note the log location
LOG_PATH="$HOME/bin/logs/razer-dpi-log.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# Log and execute - NOTE this all depends on razer-cli
# https://github.com/LoLei/razer-cli
echo "$TIMESTAMP | $1 | Set DPI to 600x600 | Set Brightness to 0" >> "$LOG_PATH"
razer-cli --dpi 600,600 --brightness 0

# Inspect the response code
if [ $? -eq 0 ]; then
	:
else
	echo "Failed!" >> "$LOG_PATH"
fi