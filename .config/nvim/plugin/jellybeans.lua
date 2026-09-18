vim.pack.add({
	{ src = _G.git_root .. "nanotech/jellybeans.vim" },
}, {
	confirm = false,
})

vim.cmd.colorscheme("jellybeans")
local cl = vim.api.nvim_get_hl(0, { name = "CursorLine" })
vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cl)
vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cl)
vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
