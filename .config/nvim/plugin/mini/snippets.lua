vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.snippets" },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
	callback = function()
		vim.cmd.packadd("mini.snippets")
		vim.cmd.packadd("friendly-snippets")

		local snippets = require("mini.snippets")
		local gen_loader = snippets.gen_loader

		snippets.setup({
			snippets = {
				gen_loader.from_lang(),
			},
			mappings = {
				jump_next = "<Tab>",
				jump_prev = "<S-Tab>",
			},
		})
	end,
})
