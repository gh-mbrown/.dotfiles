local main_mod = "SUPER"

hl.bind(main_mod .. " + Return", hl.dsp.exec_cmd("ghostty"))
hl.bind(main_mod .. " + T", hl.dsp.exec_cmd("wezterm start --always-new-process"))
hl.bind(main_mod .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(main_mod .. " + ALT + B", hl.dsp.exec_cmd("firefox --private-window"))
hl.bind(main_mod .. " + ALT + Space", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(main_mod .. " + SHIFT + ESCAPE", hl.dsp.exec_cmd("btop"))
hl.bind(main_mod .. " + SHIFT + S", hl.dsp.exec_cmd("shutdown -h now"))
hl.bind(main_mod .. " + SHIFT + L", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(
    main_mod .. " + SHIFT + E",
    hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)
hl.bind(main_mod .. " + X", hl.dsp.window.close())
hl.bind(main_mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(main_mod .. " + F", hl.dsp.window.float({ action = "fullscreen" }))
hl.bind(main_mod .. " + P", hl.dsp.window.pseudo())

-- Workspace bindings
hl.bind(main_mod .. " + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind(main_mod .. " + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind(main_mod .. " + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind(main_mod .. " + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind(main_mod .. " + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind(main_mod .. " + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind(main_mod .. " + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind(main_mod .. " + 8", hl.dsp.focus({ workspace = "8" }))
hl.bind(main_mod .. " + 9", hl.dsp.focus({ workspace = "9" }))
hl.bind(main_mod .. " + ALT + 1", hl.dsp.window.move({ workspace = "1" }))
hl.bind(main_mod .. " + ALT + 2", hl.dsp.window.move({ workspace = "2" }))
hl.bind(main_mod .. " + ALT + 3", hl.dsp.window.move({ workspace = "3" }))
hl.bind(main_mod .. " + ALT + 4", hl.dsp.window.move({ workspace = "4" }))
hl.bind(main_mod .. " + ALT + 5", hl.dsp.window.move({ workspace = "5" }))

-- Window Bindings
hl.bind(main_mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(main_mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. " + ALT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(main_mod .. " + ALT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(main_mod .. " + ALT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(main_mod .. " + ALT + L", hl.dsp.window.move({ direction = "right" }))

-- System stuff
hl.bind(
    "XF86AudioRaiseVolume",
    function ()
        hl.dispatch(hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
        hl.dispatch(hl.dsp.exec_cmd("~/.config/hypr/scripts/volume-notify.sh"))
    end,
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    function ()
        hl.dispatch(hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%-"))
        hl.dispatch(hl.dsp.exec_cmd("~/.config/hypr/scripts/volume-notify.sh"))
    end,
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    function ()
        hl.dispatch(hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
        hl.dispatch(hl.dsp.exec_cmd("~/.config/hypr/scripts/volume-notify.sh"))
    end,
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
