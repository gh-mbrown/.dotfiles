vim.pack.add({
	{ src = _G.git_root .. "neovim/nvim-lspconfig" },
}, {
	confirm = false,
	load = function() end,
})

local servers = {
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
}

local exc_ft = {
	["help"] = true,
	["qf"] = true,
	["mininotify"] = true,
	["minipick"] = true,
	["query"] = true,
	["undotree"] = true,
	["diff"] = true,
	["fugitive"] = true,
	["oil"] = true,
}

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	once = true,
	callback = function()
		vim.cmd.packadd("nvim-lspconfig")
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		local ft = vim.bo.filetype

		if exc_ft[ft] then
			return
		end

		local server = servers[ft]
		if not server then
			return
		end
		for _, x in ipairs(server) do
			if vim.lsp.is_enabled(x) then
				goto continue
			end
			vim.lsp.enable(x)

			::continue::
		end
	end,
})
