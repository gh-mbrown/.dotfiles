local M = {}
M.__index = M

function M.exec (command)
    local handle = io.popen(command)
    if not handle then return nil end
    local output = handle:read("*a")
    handle:close()
    return output:gsub("%s+$", "")
end

return M
