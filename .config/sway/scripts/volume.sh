#!/bin/sh

id=9993

case "$1" in
    up)
        wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+
        ;;
    down)
        wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%-
        ;;
    mute)
        wpctl set-mute -l 1 @DEFAULT_AUDIO_SINK@ toggle
        ;;
esac

volume_raw=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $2}')
volume=$(printf "%.0f" "$(echo "$volume_raw * 100" | bc)")
muted=$(wpctl get-mute @DEFAULT_AUDIO_SINK@ | grep -o "MUTED")

if [ "$muted" = "true" ]; then
    notify-send -a "volume" -u low -r "$id" -h int:value:0 "Volume Muted" ""
else
    notify-send -a volume -u low -r "$id" -h int:value:"$volume" "Volume: ${volume}%" ""
fi
