local M = {}
local lazy = {
	buffers = "utils.buffers",
	icons = "utils.icons",
	quickfix = "utils.quickfix",
}

setmetatable(M, {
	__index = function(t, key)
		local path = lazy[key]
		if path then
			local mod = require(path)
			rawset(t, key, mod)
			return mod
		end
	end,
})

return M
