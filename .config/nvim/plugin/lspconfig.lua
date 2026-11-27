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
}

local active_servers = {}

local function pretty_print_servers(servers)
	local lst = {}

	for _, v in pairs(servers) do
		for _, v2 in ipairs(v) do
			if vim.tbl_contains(lst, v2, {}) then
				goto continue
			end
			table.insert(lst, v2)
			::continue::
		end
	end

	return lst
end

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local server = all_servers[args.match]
		if not server then
			return
		end

		vim.cmd.LspconfigLoad()

		for _, x in ipairs(server) do
			vim.lsp.enable(x)
		end

		active_servers[args.match] = server
		all_servers[args.match] = nil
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

vim.api.nvim_create_user_command("LspconfigActiveServers", function()
	require("utils").buffers.list_to_buffer(pretty_print_servers(active_servers))
end, {})

vim.keymap.set("n", "<leader>la", "<cmd>LspconfigActiveServers<CR>", { desc = "Print Active LSP Servers" })
