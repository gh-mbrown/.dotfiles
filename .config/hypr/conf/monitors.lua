hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 2 })
hl.on("config.reloaded", function ()
    hl.exec_cmd("~/.config/hypr/scripts/lidcheck.sh")
end)
