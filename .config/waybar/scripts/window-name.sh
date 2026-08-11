#!/usr/bin/env bash

class=$(hyprctl activewindow -j 2>/dev/null | jq -r ".class // empty")

case "$class" in
    com.mitchellh.ghostty) echo Ghostty ;;
    firefox) echo FireFox ;;
    *) hyprctl activewindow -j 2>/dev/null | jq -r ".title // empty | @html"
esac
