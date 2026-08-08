hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.on("config.reloaded", function ()
    hl.exec_cmd("~/.config/hypr/scripts/lidcheck.sh")
end)
