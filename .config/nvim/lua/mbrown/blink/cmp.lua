local loaded = false
vim.api.nvim_create_user_command("CmpLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("blink.cmp")
	vim.cmd.packadd("friendly-snippets")

	require("blink.cmp").setup({
		enabled = function()
			return not vim.tbl_contains(_G.ignore_files, vim.bo.filetype)
		end,
		cmdline = {
			enabled = true,
			keymap = {
				preset = "inherit",
				["<Tab>"] = { "show" },
				["<C-h>"] = { "hide" },
			},
			completion = {
				-- menu = {
				-- 	auto_show = true,
				-- },
				ghost_text = {
					enabled = true,
				},
			},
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

vim.api.nvim_create_autocmd({ "InsertEnter", "CmdlineEnter" }, {
	once = true,
	command = "CmpLoad",
})
