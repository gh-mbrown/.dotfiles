vim.pack.add({
	{ src = _G.git_root .. "WTFox/jellybeans.nvim" },
}, {
	confirm = false,
})

require("jellybeans").setup({
	flat_ui = false,
	plugins = {
		all = false,
		auto = false,
	},
	on_highlights = function(hl, c)
		local cl = hl.CursorLine
		hl.MiniPickPreviewLine = cl
		hl.MiniPickMatchCurrent = cl
		hl.SignColumn = { bg = "none" }
		hl.CursorLine = { bg = "none" }
	end,
})

vim.cmd.colorscheme("jellybeans")
