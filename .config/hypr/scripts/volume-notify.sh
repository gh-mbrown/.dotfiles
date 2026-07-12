#!/usr/bin/env bash

id=9993

mute_status=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -o "MUTED")
vol_raw=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $2}')
vol=$(printf "%.0f" "$(echo "$vol_raw * 100" | bc)")

if [ "$mute_status" = "MUTED" ]; then
    notify-send -a "volume" -u low -r "$id" -h int:value:0 "Volume Muted" ""
else
    notify-send -a "volume" -u low -r "$id" -h int:value:"$vol" "Volume: ${vol}%" ""
fi
