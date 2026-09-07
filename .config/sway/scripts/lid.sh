#!/bin/sh

LID_STATE=$(cat /proc/acpi/button/lid/*/state | awk '{print $2}')
case "$LID_STATE" in
    closed)
        swaymsg output eDP-1 disable
        ;;
    open)
        swaymsg output eDP-1 enable
        ;;
    *)
        echo "Usage: $0 {closed|open}"
        exit 1
        ;;
esac
