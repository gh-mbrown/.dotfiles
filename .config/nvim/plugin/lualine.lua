require("utils.pack").add({
	{ src = _G.git_root .. "nvim-lualine/lualine.nvim" },
})

-- Blank statusline until lualine takes over, right after the first draw
vim.o.statusline = " "

require("utils.pack").after_draw(function()
	vim.cmd.CatppuccinLoad() -- lualine's theme lives in catppuccin
	vim.cmd.IconsLoad()
	vim.cmd.packadd("lualine.nvim")
	require("lualine").setup({
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch", "diff", "diagnostics" },
			lualine_c = {
				{
					"filename",
					path = 1,
				},
			},
			lualine_x = {
				{
					"filetype",
					icon_only = true,
				},
			},
			lualine_y = { "lsp_status" },
			lualine_z = { "location" },
		},
		inactive_sections = {
			lualine_a = {},
			lualine_b = {},
			lualine_c = {
				{
					"filename",
					path = 1,
				},
			},
			lualine_x = {},
			lualine_y = {},
			lualine_z = {},
		},
	})
end)
