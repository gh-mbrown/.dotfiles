vim.pack.add({
	{ src = _G.git_root .. "ayu-theme/ayu-vim" },
}, {
	confirm = false,
})

vim.g.ayucolor = "dark"
vim.cmd.colorscheme("ayu")
local cl = vim.api.nvim_get_hl(0, { name = "CursorLine" })
local nm = vim.api.nvim_get_hl(0, { name = "CursorLineNr" })
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cl)
vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cl)
vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(
	0,
	"CursorLineNr",
	(function()
		local c = nm
		c.bg = "none"
		return c
	end)()
)
