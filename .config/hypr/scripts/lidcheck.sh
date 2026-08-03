#!/usr/bin/env bash

lid_state=$(cat /proc/acpi/button/lid/LID*/state 2>/dev/null | awk '{print $2}')
if [ "$lid_state" = "open" ]; then
    hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = false })' 
    # pkill waybar
    # waybar &
elif [ "$lid_state" = "closed" ]; then
    hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = true })' 
    # pkill waybar
    # waybar &
fi
