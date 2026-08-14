local M = {}
M.__index = M

function M.exec (command)
    local handle = io.popen(command)
    if not handle then return nil end
    local output = handle:read("*a")
    handle:close()
    return output:gsub("%s+$", "")
end

function M.monitor_check ()
    local state = M.exec("cat /proc/acpi/button/lid/*/state")
    if state and state:match("open") then
        hl.monitor({ output = "eDP-1", disabled = false })
    else
        hl.monitor({ output = "eDP-1", disabled = true })
    end
end

return M
