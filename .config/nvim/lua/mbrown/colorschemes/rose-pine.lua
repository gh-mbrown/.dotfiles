vim.api.nvim_create_autocmd("ColorSchemePre", {
	once = true,
	pattern = "rose-pine",
	callback = function()
		vim.cmd.packadd("rose-pine")
		require("rose-pine").setup({
			variant = "main",
			styles = {
				italic = false,
			},
			highlight_groups = {
				CursorLine = { bg = "none" },
				MiniPickPreviewLine = { bg = "overlay" },
				MiniPickMatchCurrent = { bg = "overlay" },
			},
		})
	end,
})
