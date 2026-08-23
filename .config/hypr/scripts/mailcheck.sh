#!/usr/bin/env sh

COUNT=$(neomutt -F ~/.config/neomutt/neomuttrc -Z 2>/dev/null; echo $?)

if [ "$COUNT" -eq 0 ]; then
    notify-send -a neomutt "New Email" "You have $COUNT new messages in your inbox"
fi
