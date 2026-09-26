vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.notify" },
}, {
	confirm = false,
})

local notify = require("mini.notify")
notify.setup({
	lsp_progress = {
		enable = true,
	},
	window = {
		config = function()
			local has_statusline = vim.o.laststatus > 0
			local pad = vim.o.cmdheight + (has_statusline and 1 or 0)
			return {
				anchor = "SE",
				col = vim.o.columns,
				row = vim.o.lines - pad,
			}
		end,
	},
})
vim.keymap.set("n", "<leader>nh", notify.show_history, { desc = "Notify History" })
