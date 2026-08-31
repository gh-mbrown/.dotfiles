vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "blink.pairs" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("blink.pairs")
				vim.cmd.packadd("blink.lib")
			end
			require("blink.pairs").download():pwait(60000)
		end
	end,
})

vim.pack.add({
	{ src = _G.git_root .. "saghen/blink.cmp", version = vim.version.range("1.*") },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
	{ src = _G.git_root .. "saghen/blink.indent" },
	{ src = _G.git_root .. "saghen/blink.lib" },
	{ src = _G.git_root .. "saghen/blink.pairs", version = vim.version.range("*") },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	callback = function()
		vim.cmd.packadd("blink.pairs")
		vim.cmd.packadd("blink.lib")
		vim.cmd.packadd("blink.cmp")
		vim.cmd.packadd("friendly-snippets")

		local blink = require("blink.cmp")
		blink.setup({
			enabled = function()
				return not vim.tbl_contains({ "fff_input", "oil" }, vim.bo.filetype)
			end,
			keymap = { preset = "default" },
			appearance = {
				nerd_font_variant = "mono",
			},
			completion = {
				documentation = { auto_show = true },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = {
				implementation = "prefer_rust_with_warning",
			},
		})

		require("blink.pairs").setup({
			highlights = {
				groups = {
					"BlinkPairsRed",
					"BlinkPairsYellow",
					"BlinkPairsBlue",
					"BlinkPairsOrange",
					"BlinkPairsGreen",
					"BlinkPairsPurple",
					"BlinkPairsCyan",
				},
			},
			mappings = {
				disabled_filetypes = { "fff_input", "vim", "oil" },
			},
		})
	end,
})

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	once = true,
	callback = function()
		vim.cmd.packadd("blink.indent")
		require("blink.indent").setup({
			blocked = {
				filetypes = {
					include_defaults = true,
					"git",
					"oil",
				},
			},
		})
	end,
})
