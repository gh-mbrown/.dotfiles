vim.pack.add({
	{ src = _G.git_root .. "stevearc/conform.nvim" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	once = true,
	callback = function()
		vim.cmd.packadd("conform.nvim")
		local conform = require("conform")
		conform.setup({
			formatters_by_ft = {
				lua = { "stylua", lsp_format = "fallback" },
				zig = { "zig fmt", lsp_format = "fallback" },
				rust = { "rustfmt", lsp_format = "fallback" },
			},
		})

		vim.api.nvim_create_autocmd("BufWritePre", {
			pattern = "*",
			callback = function(args)
				conform.format({ bufnr = args.buf })
			end,
		})
	end,
})
