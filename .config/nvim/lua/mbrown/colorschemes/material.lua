vim.api.nvim_create_autocmd("ColorSchemePre", {
	once = true,
	pattern = "material",
	callback = function()
		vim.cmd.packadd("material.nvim")
		vim.g.material_style = "darker"
		local colors = require("material.colors")
		require("material").setup({
			plugins = {
				"blink",
				"mini",
				"hop",
			},
			custom_highlights = {
				CursorLine = { bg = "none" },
				MiniPickPreviewLine = { bg = colors.backgrounds.cursor_line },
				MiniPickMatchCurrent = { bg = colors.backgrounds.cursor_line },
			},
			disable = {
				colored_cursor = true,
			},
		})
	end,
})
