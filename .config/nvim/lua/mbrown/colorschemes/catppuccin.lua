vim.api.nvim_create_autocmd("ColorSchemePre", {
	once = true,
	pattern = "catppuccin-nvim",
	callback = function()
		vim.cmd.packadd("catppuccin")
		require("catppuccin").setup({
			flavour = "mocha",
			no_italic = true,
			custom_highlights = function(colors)
				return {
					CursorLine = { bg = colors.none },
				}
			end,
			auto_integrations = false,
			integrations = {
				blink_cmp = {
					style = "bordered",
				},
				hop = true,
				mini = {
					enabled = true,
				},
				telescope = {
					enabled = true,
				},
				noice = true,
				notify = true,
				harpoon = true,
				neogit = true,
				diffview = true,
			},
		})
	end,
})
