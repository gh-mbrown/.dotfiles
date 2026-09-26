vim.pack.add({
	{ src = _G.git_root .. "stevearc/conform.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("ConformLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("conform.nvim")
	local conform = require("conform")
	conform.setup({
		formatters_by_ft = {
			lua = { "stylua", lsp_format = "fallback" },
			zig = { "zigfmt", lsp_format = "fallback" },
			rust = { "rustfmt", lsp_format = "fallback" },
		},
	})
end, {})
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		vim.cmd.ConformLoad()
		require("conform").format({ bufnr = args.buf })
	end,
})
