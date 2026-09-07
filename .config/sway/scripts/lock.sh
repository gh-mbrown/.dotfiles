#!/bin/sh

swaylock \
    --config "$HOME/.config/swaylock/config" \
    --daemonize \
    --ignore-empty-password \
    --show-failed-attempts
