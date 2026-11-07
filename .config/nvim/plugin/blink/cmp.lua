vim.pack.add({
	{ src = _G.git_root .. "saghen/blink.cmp", version = vim.version.range("1.*") },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_user_command("CompletionLoad", function()
	vim.cmd.packadd("blink.cmp")
	vim.cmd.packadd("friendly-snippets")
	require("blink.cmp").setup({
		enabled = function()
			return not vim.tbl_contains({
				"oil",
				"undotree",
				"git",
			}, vim.bo[vim.api.nvim_get_current_buf()].filetype)
		end,
		keymap = {
			preset = "default",
		},
		appearance = {
			nerd_font_variant = "mono",
		},
		completion = {
			documentation = {
				auto_show = true,
			},
		},
		sources = {
			default = {
				"lsp",
				"path",
				"snippets",
				"buffer",
			},
		},
		fuzzy = {
			implementation = "prefer_rust_with_warning",
		},
	})
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "CompletionLoad",
})
