vim.pack.add({
	{ src = _G.git_root .. "saghen/blink.cmp", version = vim.version.range("1.*") },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
}, {
	confirm = false,
	load = function() end,
})

local disabled_filetyes = {
	"oil",
	"undotree",
}

local loaded = false
vim.api.nvim_create_user_command("CompletionLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("blink.cmp")
	vim.cmd.packadd("friendly-snippets")

	require("blink.cmp").setup({
		enabled = function()
			return not vim.tbl_contains(disabled_filetyes, vim.bo.filetype)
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

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local buf = args.buf
		if vim.tbl_contains(disabled_filetyes, vim.bo[buf].filetype) then
			vim.b[buf].completion = false
			return
		end
		vim.cmd.CompletionLoad()
	end,
})
