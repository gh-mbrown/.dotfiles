#!/bin/sh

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
