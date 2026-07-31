#!/usr/bin/env bash

id=9999
bright_raw=$(brightnessctl -m | awk -F, '{print $4}')
notify-send -a "brightness" -u low -r "$id" -h int:value:"$bright_raw" "Brightness: ${bright_raw}" ""
