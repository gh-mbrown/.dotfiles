vim.pack.add({
	{ src = _G.git_root .. "neovim/nvim-lspconfig" },
}, {
	confirm = false,
	load = function() end,
})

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
	yml = { "azure_pipelines_ls" },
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
		local server = all_servers[args.match]
		if not server then
			return
		end

		all_servers[args.match] = nil

		-- Deferred so loading vim.lsp and spawning the server happen after the first draw
		vim.schedule(function()
			vim.cmd.LspconfigLoad()
			for _, x in ipairs(server) do
				vim.lsp.enable(x)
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
