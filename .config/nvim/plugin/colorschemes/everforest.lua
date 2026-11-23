vim.pack.add({
	{ src = _G.git_root .. "sainnhe/everforest" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_autocmd("ColorSchemePre", {
	callback = function(args)
		if args.match ~= "everforest" or loaded then
			return
		end

		loaded = true
		vim.cmd.packadd("everforest")

		vim.g.background = "dark"
		vim.g.everforest_background = "hard"
		vim.g.everforest_better_performance = 1
		vim.g.everforest_disable_italic_comment = 1
		vim.g.everforest_ui_contrast = "high"
		vim.g.everforest_float_style = "dim"
		vim.g.everforest_pmenu_style = "dim"
		vim.g.everforest_diagnostic_virtual_text = "colored"
	end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function(args)
		if args.match ~= "everforest" then
			return
		end

		local cl = vim.api.nvim_get_hl(0, { name = "CursorLine" })
		vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cl)
		vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cl)
		vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
	end,
})
