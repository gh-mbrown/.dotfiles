require("utils.pack").add({
	{ src = _G.git_root .. "nvim-telescope/telescope.nvim" },
	{ src = _G.git_root .. "nvim-telescope/telescope-fzy-native.nvim" },
	{ src = _G.git_root .. "nvim-lua/plenary.nvim" },
})

---comment
---@param func_name string
---@param to_require string|nil
---@param opts table|nil
local function load_telescope_run_func(func_name, to_require, opts)
	to_require = to_require and to_require or "telescope.builtin"
	opts = opts and opts or {}
	vim.cmd.TelescopeLoad()
	vim.cmd.IconsLoad()
	require(to_require)[func_name](opts)
end

local no_preview_ivy = {
	preview = false,
	theme = "ivy",
}
local ivy = {
	theme = "ivy",
}

local loaded = false
vim.api.nvim_create_user_command("TelescopeLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("telescope.nvim")
	vim.cmd.packadd("telescope-fzy-native.nvim")
	vim.cmd.packadd("plenary.nvim")

	local actions = require("telescope.actions")
	local telescope = require("telescope")
	telescope.setup({
		defaults = {
			mappings = {
				i = {
					["<esc>"] = actions.close,
					["<C-h>"] = actions.which_key,
				},
			},
			sorting_strategy = "ascending",
			layout_config = {
				horizontal = {
					prompt_position = "top",
				},
			},
			path_display = { "filename_first" },
		},
		pickers = {
			find_files = no_preview_ivy,
			git_files = no_preview_ivy,
			live_grep = ivy,
			buffers = no_preview_ivy,
			help_tags = no_preview_ivy,
			commands = no_preview_ivy,
			keymaps = no_preview_ivy,
			lsp_references = ivy,
			lsp_definitions = ivy,
			lsp_implementations = ivy,
			lsp_type_definitions = ivy,
			git_branches = no_preview_ivy,
			git_stash = no_preview_ivy,
			treesitter = ivy,
			lsp_document_symbols = ivy,
			lsp_workspace_symbols = ivy,
			diagnostics = ivy,
		},
		extensions = {
			fzy_native = {
				override_generic_sorter = false,
				override_file_sorter = true,
			},
		},
	})

	telescope.load_extension("fzy_native")
end, {})

vim.api.nvim_create_user_command("TelescopeFiles", function()
	load_telescope_run_func("find_files", nil, {
		find_command = { "fd", "-tf", "-H", "-E", "**/.git" },
	})
end, {})

vim.api.nvim_create_user_command("TelescopeGitFiles", function()
	load_telescope_run_func("git_files")
end, {})

vim.api.nvim_create_user_command("TelescopeGrep", function()
	load_telescope_run_func("live_grep")
end, {})

vim.api.nvim_create_user_command("TelescopeBuffers", function()
	load_telescope_run_func("buffers", nil, {
		show_all_buffers = false,
		select_current = false,
		sort_lastused = true,
	})
end, {})

vim.api.nvim_create_user_command("TelescopeHelp", function()
	load_telescope_run_func("help_tags")
end, {})

vim.api.nvim_create_user_command("TelescopeCommands", function()
	load_telescope_run_func("commands")
end, {})

vim.api.nvim_create_user_command("TelescopeKeymaps", function()
	load_telescope_run_func("keymaps")
end, {})

vim.api.nvim_create_user_command("TelescopeReferences", function()
	load_telescope_run_func("lsp_references")
end, {})

vim.api.nvim_create_user_command("TelescopeDefinitions", function()
	load_telescope_run_func("lsp_definitions")
end, {})

vim.api.nvim_create_user_command("TelescopeImplementations", function()
	load_telescope_run_func("lsp_implementations")
end, {})

vim.api.nvim_create_user_command("TelescopeTypeDefinitions", function()
	load_telescope_run_func("lsp_type_definitions")
end, {})

vim.api.nvim_create_user_command("TelescopeGitBranches", function()
	load_telescope_run_func("git_branches")
end, {})

vim.api.nvim_create_user_command("TelescopeGitStash", function()
	load_telescope_run_func("git_stash")
end, {})

vim.api.nvim_create_user_command("TelescopeTreesitter", function()
	load_telescope_run_func("treesitter")
end, {})

vim.api.nvim_create_user_command("TelescopeDocumentSymbols", function()
	load_telescope_run_func("lsp_document_symbols")
end, {})

vim.api.nvim_create_user_command("TelescopeWorkspaceSymbols", function()
	load_telescope_run_func("lsp_workspace_symbols")
end, {})

vim.api.nvim_create_user_command("TelescopeDiagnostics", function()
	load_telescope_run_func("diagnostics")
end, {})

vim.api.nvim_create_user_command("TelescopeNotify", function()
	vim.cmd.TelescopeLoad()
	vim.cmd.IconsLoad()
	require("telescope").extensions.notify.notify()
end, {})

vim.keymap.set("n", "<leader>pp", "<cmd>TelescopeGitFiles<CR>", { desc = "Telescope Git Files" })
vim.keymap.set("n", "<leader>pf", "<cmd>TelescopeFiles<CR>", { desc = "Telescope Files" })
vim.keymap.set("n", "<leader>pg", "<cmd>TelescopeGrep<CR>", { desc = "Telescope Grep" })
vim.keymap.set("n", "<leader>pb", "<cmd>TelescopeBuffers<CR>", { desc = "Telescope Buffers" })
vim.keymap.set("n", "<leader>ph", "<cmd>TelescopeHelp<CR>", { desc = "Telescope Help" })
vim.keymap.set("n", "<leader>pc", "<cmd>TelescopeCommands<CR>", { desc = "Telescope Commands" })
vim.keymap.set("n", "<leader>pk", "<cmd>TelescopeKeymaps<CR>", { desc = "Telescope Keymaps" })
vim.keymap.set("n", "<leader>gb", "<cmd>TelescopeGitBranches<CR>", { desc = "Telescope Git Branches" })
vim.keymap.set("n", "<leader>gS", "<cmd>TelescopeGitStash<CR>", { desc = "Telescope Git Stash" })
vim.keymap.set("n", "<leader>pt", "<cmd>TelescopeTreesitter<CR>", { desc = "Telescope Treeistter" })
vim.keymap.set("n", "<leader>ps", "<cmd>TelescopeDocumentSymbols<CR>", { desc = "Telescope Document Symbols" })
vim.keymap.set("n", "<leader>pS", "<cmd>TelescopeWorkspaceSymbols<CR>", { desc = "Telescope Workspace Symbols" })
vim.keymap.set("n", "<leader>pd", "<cmd>TelescopeDiagnostics<CR>", { desc = "Telescope Diagnostics" })
vim.keymap.set("n", "<leader>pn", "<cmd>TelescopeNotify<CR>", { desc = "Telescope Notify" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		vim.keymap.set(
			"n",
			"gd",
			"<cmd>TelescopeDefinitions<CR>",
			{ desc = "Telescope Goto Definitions", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"gi",
			"<cmd>TelescopeImplementations<CR>",
			{ desc = "Telescope Goto Implementations", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"gt",
			"<cmd>TelescopeTypeDefinitions<CR>",
			{ desc = "Telescope Goto Type Definitions", buffer = args.buf }
		)
		vim.keymap.set(
			"n",
			"gr",
			"<cmd>TelescopeReferences<CR>",
			{ desc = "Telescope Goto References", buffer = args.buf }
		)
	end,
})
