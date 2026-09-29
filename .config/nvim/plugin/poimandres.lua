vim.pack.add({
	{ src = _G.git_root .. "olivercederborg/poimandres.nvim" },
}, {
	confirm = false,
})

require("poimandres").setup({
	bold_vert_split = true,
	disable_italics = true,
})
vim.cmd.colorscheme("poimandres")
