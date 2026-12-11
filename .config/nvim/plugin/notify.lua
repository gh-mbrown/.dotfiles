require("utils.pack").add({
	{ src = _G.git_root .. "rcarriga/nvim-notify" },
})

-- Load nvim-notify on the first notification
---@diagnostic disable-next-line: duplicate-set-field
vim.notify = function(...)
	local args = vim.F.pack_len(...)
	local function load()
		vim.cmd.packadd("nvim-notify")
		local notify = require("notify")
		notify.setup({
			render = "minimal",
			stages = "static",
		})
		vim.notify = notify
		return notify(vim.F.unpack_len(args))
	end
	if vim.in_fast_event() then
		vim.schedule(load)
	else
		return load()
	end
end
