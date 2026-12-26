local formatters_by_ft = {
	lua = { "stylua", lsp_format = "fallback" },
	zig = { "zigfmt", lsp_format = "fallback" },
	ocaml = { "ocamlformat", lsp_format = "fallback" },
	cs = { "dotnet format", lsp_format = "fallback" },
	go = { "gofmt", lsp_format = "fallback" },
}

local loaded = false
vim.api.nvim_create_user_command("ConformLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("conform.nvim")
	require("conform").setup({
		formatters_by_ft = formatters_by_ft,
	})
end, {})

vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		-- Nothing to do for other filetypes, so don't load conform for them
		if not formatters_by_ft[vim.bo[args.buf].filetype] then
			return
		end
		vim.cmd.ConformLoad()
		require("conform").format({ bufnr = args.buf })
	end,
})
