local all_servers = {
	lua = { "lua_ls" },
	ocaml = { "ocamllsp" },
	cs = { "roslyn_ls" },
	html = { "html" },
	zig = { "zls" },
	python = { "pyright", "ruff" },
	c = { "clangd" },
	cpp = { "clangd" },
	ps1 = { "powershell_es" },
	yaml = { "azure_pipelines_ls" },
	go = { "gopls" },
	sh = { "bashls" },
	bash = { "bashls" },
	fish = { "fish_lsp" },
	json = { "jsonls" },
	jsonc = { "jsonls" },
	rust = { "rust_analyzer" },
	fsharp = { "fsautocomplete" },
	kdl = { "kdl_lsp" },
	nu = { "nushell" },
	qml = { "qmlls" },
}

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local servers = all_servers[args.match]
		if not servers then
			return
		end

		all_servers[args.match] = nil

		-- Deferred so loading vim.lsp and spawning the server happen after the first draw
		vim.schedule(function()
			vim.cmd.LspconfigLoad()
			-- Both must be set up before the server starts: mini.completion for its client
			-- capabilities, mini.notify to catch the server's progress messages
			vim.cmd.CompletionLoad()
			vim.lsp.config("*", { capabilities = MiniCompletion.get_lsp_capabilities() })
			vim.cmd.NotifyLoad()
			for _, server in ipairs(servers) do
				vim.lsp.enable(server)
			end
		end)
	end,
})

local loaded = false
vim.api.nvim_create_user_command("LspconfigLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("nvim-lspconfig")
end, {})
