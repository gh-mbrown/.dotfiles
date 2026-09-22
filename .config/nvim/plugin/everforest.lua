vim.pack.add({
	{ src = _G.git_root .. "sainnhe/everforest" },
}, {
	confirm = false,
})

vim.g.everforest_background = "medium"
vim.g.everforest_dim_inactive_windows = 1
vim.g.everforest_diagnostic_virtual_text = "colored"
vim.g.everforest_float_style = "blend"
vim.g.everforest_better_performance = 1
vim.cmd.colorscheme("everforest")
local cursor = vim.api.nvim_get_hl(0, { name = "CursorLine" })
vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor)
vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor)
local no_cursor = cursor
no_cursor.bg = "none"
vim.api.nvim_set_hl(0, "CursorLine", no_cursor)
