local main_mod = "SUPER"
hl.unbind("all")
hl.bind(main_mod .. " + Return", hl.dsp.exec_cmd("ghostty"))
hl.bind(main_mod .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(main_mod .. " + SHIFT + B", hl.dsp.exec_cmd("firefox --private-window"))
hl.bind(main_mod .. " + S", hl.dsp.exec_cmd("spotify-launcher"))
hl.bind(main_mod .. " + Space", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(main_mod .. " + SHIFT + S", hl.dsp.exec_cmd("shutdown -h now"))
hl.bind(main_mod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(
    main_mod .. " + SHIFT + E",
    hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)
hl.bind(main_mod .. " + X", hl.dsp.window.close())
hl.bind(main_mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(main_mod .. " + F", hl.dsp.window.float({ action = "fullscreen" }))
hl.bind(main_mod .. " + P", hl.dsp.window.pseudo())
hl.bind(main_mod .. " + E", hl.dsp.exec_cmd("dolphin"))
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(main_mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(main_mod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = true, }))
end
hl.bind(main_mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(main_mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. " + ALT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(main_mod .. " + ALT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(main_mod .. " + ALT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(main_mod .. " + ALT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(main_mod .. " + N", hl.dsp.exec_cmd("dunstctl close"))
hl.bind(main_mod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl close-all"))
hl.bind(main_mod .. " + I", hl.dsp.exec_cmd("dunstctl context"))
hl.bind(
    "XF86AudioRaiseVolume",
    function()
        hl.dispatch(hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
        hl.dispatch(hl.dsp.exec_cmd("~/.config/hypr/scripts/volume-notify.sh"))
    end,
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    function()
        hl.dispatch(hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%-"))
        hl.dispatch(hl.dsp.exec_cmd("~/.config/hypr/scripts/volume-notify.sh"))
    end,
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    function()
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
hl.bind("XF86MonBrightnessUp", function()
    hl.dispatch(hl.dsp.exec_cmd("brightnessctl set 5%+"))
    hl.dispatch(hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness-notify.sh +"))
end, { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", function()
    hl.dispatch(hl.dsp.exec_cmd("brightnessctl set 5%-"))
    hl.dispatch(hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness-notify.sh -"))
end, { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("switch:Lid Switch", function()
    local state = Io.exec("cat /proc/acpi/button/lid/*/state")
    if state and state:match("open") then
        hl.monitor({ output = "eDP-1", disabled = false })
    else
        hl.monitor({ output = "eDP-1", disabled = true })
    end
end)
