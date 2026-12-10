vim.pack.add({
	{ src = _G.git_root .. "catppuccin/nvim", name = "catppuccin" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_autocmd("ColorSchemePre", {
	callback = function(args)
		if args.match ~= "catppuccin" or loaded then
			return
		end
		loaded = true

		vim.cmd.packadd("catppuccin")

		require("catppuccin").setup({
			flavour = "mocha",
			transparent_background = false,
			float = {
				transparent = true,
				solid = false,
			},
			no_italic = true,
			custom_highlights = function(colors)
				return {
					CursorLine = { bg = colors.none },
					MiniPickPreviewLine = { bg = colors.overlay0 },
					MiniPickMatchCurrent = { bg = colors.overlay0 },
				}
			end,
			auto_integrations = false,
			integrations = {
				mini = {
					enabled = true,
					indentscope_color = "",
				},
				hop = true,
				blink_indent = true,
				blink_pairs = true,
				blink_cmp = {
					style = "bordered",
				},
			},
		})
	end,
})
