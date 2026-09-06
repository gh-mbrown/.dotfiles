vim.pack.add({
	{ src = _G.git_root .. "catppuccin/nvim" },
}, {
	confirm = false,
})

require("catppuccin").setup({
	flavour = "mocha",
	transparent_background = false,
	float = {
		transparent = false,
	},
	custom_highlights = function(_)
		return {
			CursorLine = { bg = "none" },
		}
	end,
	auto_integrations = false,
	integrations = {
		hop = true,
		harpoon = true,
		mini = {
			enabled = true,
			indentscope_color = "text",
		},
		diffview = true,
		neogit = true,
	},
	compile_path = vim.fn.stdpath("cache") .. "/catppuccin",
})

vim.cmd.colorscheme("catppuccin-nvim")
