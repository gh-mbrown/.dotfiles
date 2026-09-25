#!/bin/sh

case "$1" in
    up)
        pamixer -i 5
        ;;
    down)
        pamixer -d 5
        ;;
    mute)
        pamixer -t
        ;;
esac

volume=$(pamixer --get-volume)
muted=$(pamixer --get-mute)

if [ "$muted" = "true" ]; then
    notify-send \
        -h string:x-canonical-private-synchronous:volume \
        "Volume" \
        "Muted"
else
    notify-send \
        -h int:value:"$volume" \
        -h string:x-canonical-private-synchronous:volume \
        "Volume" \
        "$volume%"
fi
