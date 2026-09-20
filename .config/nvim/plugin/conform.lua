vim.pack.add({
	{ src = _G.git_root .. "stevearc/conform.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
local format_fun = nil
local function load_conform()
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
			-- c = { "clang-format", lsp_format = "fallback" },
		},
	})
	format_fun = conform.format
end
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		load_conform()
		if format_fun then
			format_fun({ bufnr = args.buf })
		else
			vim.notify("Something went wrong in conform setup", vim.log.levels.ERROR)
		end
	end,
})
