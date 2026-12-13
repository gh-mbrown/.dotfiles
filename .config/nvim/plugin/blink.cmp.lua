require("utils.pack").add({
	{ src = _G.git_root .. "saghen/blink.cmp", range = "1.*" },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
})

local loaded = false
vim.api.nvim_create_user_command("CmpLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("blink.cmp") -- its plugin/ file adds completion capabilities to vim.lsp.config("*")
	vim.cmd.packadd("friendly-snippets")

	require("blink.cmp").setup({
		cmdline = {
			enabled = false,
		},
		completion = {
			keyword = {
				range = "full",
			},
			accept = {
				auto_brackets = {
					enabled = false,
				},
			},
			list = {
				selection = {
					preselect = true,
					auto_insert = false,
				},
			},
			menu = {
				auto_show = true,
				draw = {
					columns = {
						{ "label", "label_description", gap = 1 },
						{ "kind_icon", "kind" },
					},
				},
			},
			documentation = {
				auto_show = true,
				auto_show_delay_ms = 0,
			},
			ghost_text = {
				enabled = false,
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
			implementation = "lua",
		},
		snippets = {
			preset = "default",
		},
		signature = {
			enabled = true,
		},
	})
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "CmpLoad",
})
