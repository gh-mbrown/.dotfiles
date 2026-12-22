vim.api.nvim_create_autocmd("UIEnter", {
	once = true,
	callback = function()
		vim.defer_fn(function()
			vim.cmd.packadd("lualine.nvim")
			require("lualine").setup({
				options = {
					theme = "catppuccin-nvim",
				},
				sections = {
					lualine_a = { "mode" },
					lualine_b = { "branch", "diff", "diagnostics" },
					lualine_c = {
						{
							"filename",
							file_status = true,
							path = 1,
						},
					},
					lualine_x = {},
					lualine_y = {
						{
							"lsp_status",
							ignore_lsp = { "mini.snippets" },
						},
					},
					lualine_z = { "location" },
				},
			})
		end, 1)
	end,
})
