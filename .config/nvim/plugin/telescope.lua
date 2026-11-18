vim.pack.add({
	{ src = _G.git_root .. "nvim-telescope/telescope.nvim" },
	{ src = _G.git_root .. "nvim-telescope/telescope-fzy-native.nvim" },
	{ src = _G.git_root .. "nvim-telescope/telescope-ui-select.nvim" },
	{ src = _G.git_root .. "nvim-lua/plenary.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local ivy_no_preview = {
	theme = "ivy",
	previewer = false,
}

local loaded = false
vim.api.nvim_create_user_command("TelescopeLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("telescope.nvim")
	vim.cmd.packadd("telescope-fzy-native.nvim")
	vim.cmd.packadd("telescope-ui-select.nvim")
	vim.cmd.packadd("plenary.nvim")

	local actions = require("telescope.actions")
	local telescope = require("telescope")

	telescope.setup({
		defaults = {
			mappings = {
				i = {
					["<esc>"] = actions.close,
				},
			},
			sorting_strategy = "ascending",
			layout_config = {
				horizontal = {
					prompt_position = "top",
				},
			},
		},
		pickers = {
			find_files = ivy_no_preview,
			buffers = ivy_no_preview,
			live_grep = {
				theme = "ivy",
			},
			help_tags = ivy_no_preview,
			keymaps = ivy_no_preview,
			treesitter = {
				theme = "ivy",
			},
			commands = ivy_no_preview,
			lsp_references = {
				theme = "ivy",
			},
			lsp_definitions = {
				theme = "ivy",
			},
			lsp_implementations = {
				theme = "ivy",
			},
			diagnostics = {
				theme = "ivy",
			},
			lsp_document_symbols = {
				theme = "ivy",
			},
			lsp_workspace_symbols = {
				theme = "ivy",
			},
			lsp_type_definitions = {
				theme = "ivy",
			},
			git_branches = ivy_no_preview,
			git_stash = ivy_no_preview,
		},
		extensions = {
			fzy_native = {
				override_generic_sorter = false,
				override_file_sorter = true,
			},
			["ui-select"] = {
				require("telescope.themes").get_dropdown(),
			},
			["notify"] = {
				require("telescope.themes").get_dropdown(),
			},
		},
	})

	telescope.load_extension("fzy_native")
	telescope.load_extension("ui-select")

	vim.cmd.IconsLoad()
end, {})

vim.ui.select = function(...)
	vim.ui.select = nil
	vim.cmd.TelescopeLoad()
	return vim.ui.select(...)
end

vim.api.nvim_create_user_command("TelescopeFind", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").find_files()
end, {})

vim.api.nvim_create_user_command("TelescopeBuffers", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").buffers()
end, {})

vim.api.nvim_create_user_command("TelescopeGrep", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").live_grep()
end, {})

vim.api.nvim_create_user_command("TelescopeHelp", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").help_tags()
end, {})

vim.api.nvim_create_user_command("TelescopeKeymaps", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").keymaps()
end, {})

vim.api.nvim_create_user_command("TelescopeTreesitter", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").treesitter()
end, {})

vim.api.nvim_create_user_command("TelescopeCommands", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").commands()
end, {})

vim.api.nvim_create_user_command("TelescopeReferences", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").lsp_references()
end, {})

vim.api.nvim_create_user_command("TelescopeDefinitions", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").lsp_definitions()
end, {})

vim.api.nvim_create_user_command("TelescopeImplementations", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").lsp_implementations()
end, {})

vim.api.nvim_create_user_command("TelescopeDiagnostics", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").diagnostics()
end, {})

vim.api.nvim_create_user_command("TelescopeDocumentSymbols", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").lsp_document_symbols()
end, {})

vim.api.nvim_create_user_command("TelescopeWorkspaceSymbols", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").lsp_workspace_symbols()
end, {})

vim.api.nvim_create_user_command("TelescopeTypeDefinitions", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").lsp_type_definitions()
end, {})

vim.api.nvim_create_user_command("TelescopeBranches", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").git_branches()
end, {})

vim.api.nvim_create_user_command("TelescopeStash", function()
	vim.cmd.TelescopeLoad()
	require("telescope.builtin").git_stash()
end, {})

vim.keymap.set("n", "<leader>pf", "<cmd>TelescopeFind<CR>", { desc = "Telescope find files in CWD" })
vim.keymap.set("n", "<leader>pb", "<cmd>TelescopeBuffers<CR>", { desc = "Telescope open buffers" })
vim.keymap.set("n", "<leader>p/", "<cmd>TelescopeGrep<CR>", { desc = "Telescope Grep" })
vim.keymap.set("n", "<leader>ph", "<cmd>TelescopeHelp<CR>", { desc = "Telescope help" })
vim.keymap.set("n", "<leader>p?", "<cmd>TelescopeKeymaps<CR>", { desc = "Telescope keymaps" })
vim.keymap.set("n", "<leader>pt", "<cmd>TelescopeTreesitter<CR>", { desc = "Telescope treesitter" })
vim.keymap.set("n", "<leader>pc", "<cmd>TelescopeCommands<CR>", { desc = "Telescope commands" })
vim.keymap.set("n", "<leader>pg", "<cmd>TelescopeBranches<CR>", { desc = "Telescope Git Branches" })
vim.keymap.set("n", "<leader>px", "<cmd>TelescopeStash<CR>", { desc = "Telescope Git Stash" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		vim.keymap.set(
			"n",
			"gr",
			"<cmd>TelescopeReferences<CR>",
			{ desc = "Telescope LSP References", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"gd",
			"<cmd>TelescopeDefinitions<CR>",
			{ desc = "Telescope LSP Definitions", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"gi",
			"<cmd>TelescopeImplementations<CR>",
			{ desc = "Telescope LSP Implementations", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"<leader>pd",
			"<cmd>TelescopeDiagnostics<CR>",
			{ desc = "Telescope LSP Diagnostics", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"<leader>ps",
			"<cmd>TelescopeDocumentSymbols<CR>",
			{ desc = "Telescope LSP Document Symbols", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"<leader>pS",
			"<cmd>TelescopeWorkspaceSymbols<CR>",
			{ desc = "Telescope LSP Workspace Symbols", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"gt",
			"<cmd>TelescopeTypeDefinitions<CR>",
			{ desc = "Telescope LSP Type Definitions ", buffer = args.buf }
		)
	end,
})
