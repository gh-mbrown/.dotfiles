vim.pack.add({
	{ src = _G.git_root .. "nyoom-engineering/oxocarbon.nvim" },
}, {
	confirm = false,
})

vim.opt.background = "dark"
vim.cmd.colorscheme("oxocarbon")
local search = vim.api.nvim_get_hl(0, { name = "search" })
vim.api.nvim_set_hl(0, "MiniPickMatchRanges", { fg = search.bg })
vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", { bg = "none" })
