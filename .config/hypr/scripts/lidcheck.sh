#!/usr/bin/env sh

state=$(cat /proc/acpi/button/lid/*/state)

if [ "$state" = "open" ]; then
    hyprctl dispatch 'hl.monitor({ output = "eDP-1", disabled = false })'
else
    hyprctl dispatch 'hl.montior({ output = "eDP-1", disabled = true })'
fi
