#!/bin/bash

LOGFILE="/var/log/simpleService.log"

{
    echo "$(TZ=Europe/Kyiv date +'%d %b %y %H:%M :')"
    ps -eo comm,%mem --sort=-%mem | head -n 11 | tail -n 10
    echo "---------------"
} >> "$LOGFILE"
