#!/bin/sh

choice=$(printf "Lock\nSuspend\nLogout\nReboot\nShutdown" | fuzzel --dmenu --prompt="Power: ")

case "$choice" in
    Lock)
        swaylock \
            --config "$HOME/.config/swaylock/config" \
            --daemonize \
            --ignore-empty-password \
            --show-failed-attempts
        ;;
    Suspend)
        systemctl suspend
        ;;
    Logout)
        swaymsg exit
        ;;
    Reboot)
        systemctl reboot
        ;;
    Shutdown)
        systemctl poweroff
        ;;
esac
