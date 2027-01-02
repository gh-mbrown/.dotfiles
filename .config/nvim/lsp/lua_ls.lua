return {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = vim.fn.has("nvim-0.11.3") == 1 and {
		{ ".emmyrc.json", ".luarc.json", ".luarc.jsonc" },
		{ ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" },
		{ ".git" },
	} or vim.list_extend(
		vim.list_extend(
			{ ".emmyrc.json", ".luarc.json", ".luarc.jsonc" },
			{ ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" }
		),
		{ ".git" }
	),
	settings = {
		Lua = {
			codelens = { enable = true },
			runtime = {
				version = "LuaJIT",
			},
			hint = { enable = true, semicolon = "Disable" },
			diagnostics = {
				globals = { "vim", "hl" },
			},
		},
	},
}
