vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.statusline" },
}, {
	confirm = false,
})

local sl = require("mini.statusline")
sl.setup({
	content = {
		active = function()
			local mode, mode_hl = sl.section_mode({})
			local diagnostics = sl.section_diagnostics({ signs = { ERROR = "!", WARN = "?", INFO = "@", HINT = "*" } })
			local filename = sl.section_filename({})
			local loc = sl.section_location({})
			local search = sl.section_searchcount({})
			return sl.combine_groups({
				{ hl = mode_hl, strings = { mode } },
				{ hl = "MiniStatuslineDevinfo", strings = { diagnostics } },
				"%<",
				{ hl = "MiniStatuslineFilename", strings = { filename } },
				"%=",
				{ hl = "MiniStatuslineDevinfo", strings = { search } },
				{ hl = mode_hl, strings = { loc } },
			})
		end,
	},
})
