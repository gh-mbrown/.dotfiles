#!/usr/bin/env bash

hyprctl eval 'hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 2 })'
pkill waybar
waybar &
