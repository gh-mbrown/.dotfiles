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
			local git = sl.section_git({})
			local diff = sl.section_diff({})
			local diagnostics = sl.section_diagnostics({ signs = { ERROR = "!", WARN = "?", INFO = "@", HINT = "*" } })
			local filename = sl.section_filename({})
			local loc = sl.section_location({})
			local search = sl.section_searchcount({})
			return sl.combine_groups({
				{ hl = mode_hl, strings = { mode } },
				{ hl = "MiniStatuslineDevinfo", strings = { git, diff } },
				"%<",
				{ hl = "MiniStatuslineFilename", strings = { filename } },
				"%=",
				{ hl = "MiniStatuslineDevinfo", strings = { diagnostics } },
				{ hl = mode_hl, strings = { search, loc } },
			})
		end,
	},
})
