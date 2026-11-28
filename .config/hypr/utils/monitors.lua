local M = {}
M.__index = M

function M.lid_closed()
	local f = io.popen("cat /proc/acpi/button/lid/*/state 2> /dev/null")
	if not f then
		return false
	end
	local state = f:read("*a") or ""
	f:close()
	return state:find("closed") ~= nil
end

return M
