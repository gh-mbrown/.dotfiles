vim.pack.add({
	{ src = _G.git_root .. "gbprod/nord.nvim" },
}, {
	confirm = false,
})

require("nord").setup({
	on_highlights = function(hl, _)
		hl.MiniPickPreviewLine = hl.CursorLine
		hl.MiniPickMatchCurrent = hl.CursorLine
		hl.CursorLine = { bg = "none" }
	end,
})

vim.cmd.colorscheme("nord")
