vim.pack.add({
	{ src = _G.git_root .. "nordtheme/vim" },
}, {
	confirm = false,
})

vim.g.nord_uniform_diff_background = 1
vim.cmd.colorscheme("nord")
