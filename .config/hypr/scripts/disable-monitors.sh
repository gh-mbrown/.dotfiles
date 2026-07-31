#!/usr/bin/env bash

count=$(hyprctl monitors -j | jq "length")

if [ "$count" -gt 1 ]; then
    hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = true })'
    pkill waybar
    waybar &
else
    systemctl suspend
fi
