require("utils.pack").add({
	{ src = _G.git_root .. "folke/which-key.nvim" },
})

require("utils.pack").after_draw(function()
	vim.cmd.packadd("which-key.nvim")
	local wk = require("which-key")
	wk.setup({
		preset = "classic",
		delay = 0,
	})
	wk.add({
		{ "<leader>b", group = "Buffers" },
		{ "<leader>c", group = "Code" },
		{ "<leader>e", group = "Hop" },
		{ "<leader>f", group = "Oil" },
		{ "<leader>g", group = "Fugitive" },
		{ "<leader>i", group = "Inspect" },
		{ "<leader>n", group = "Notify" },
		{ "<leader>p", group = "Telescope" },
		{ "<leader>r", group = "Reload" },
		{ "<leader>t", group = "Treesitter" },
		{ "<leader>u", group = "Undotree" },
		{ "<leader>w", group = "Windows" },
		{ "<leader>x", group = "Plugins" },
	})
end)
