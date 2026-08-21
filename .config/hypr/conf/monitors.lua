hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
local state = Io.exec("cat /proc/acpi/button/lid/*/state")
if state and state:match("open") then
    hl.monitor({ output = "eDP-1", disabled = false })
else
    hl.monitor({ output = "eDP-1", disabled = true })
end
