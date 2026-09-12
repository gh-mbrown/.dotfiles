#!/usr/bin/env sh

lid_state=$(cat /proc/acpi/button/lid/*/state | awk '{print $2}')
case "$lid_state" in
    closed)
        hyprctl dispatch "hl.monitor({ output = 'eDP-1', disabled = true })"
        ;;
    open)
        hyptctl dispatch "hl.monitor({ output = 'eDP-1', disabled = false })"
        ;;
    *)
        echo "Usage: $0 {closed|open}"
        exit 1
        ;;
esac
