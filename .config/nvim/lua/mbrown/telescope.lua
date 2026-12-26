local original = vim.ui.select
local function select(...)
	if vim.ui.select == select then
		vim.ui.select = original
	end
	vim.cmd.TelescopeLoad()
	return vim.ui.select(...)
end
vim.ui.select = select

local loaded = false
vim.api.nvim_create_user_command("TelescopeLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("telescope.nvim")
	vim.cmd.packadd("plenary.nvim")
	vim.cmd.packadd("telescope-fzy-native.nvim")
	vim.cmd.packadd("telescope-ui-select.nvim")

	local telescope = require("telescope")
	telescope.setup({
		defaults = {
			layout_strategy = "flex",
			sorting_strategy = "ascending",
			layout_config = {
				horizontal = {
					prompt_position = "top",
				},
				vertical = {
					prompt_position = "top",
				},
			},
			path_display = { "filename_first" },
			mappings = {
				i = {
					["<esc>"] = "close",
					["<C-h>"] = "which_key",
				},
			},
		},
		extensions = {
			fzy_native = {
				override_generic_sorter = false,
				override_file_sorter = true,
			},
		},
	})
	telescope.load_extension("fzy_native")
	telescope.load_extension("ui-select")
	if pcall(require, "noice") then
		telescope.load_extension("noice")
	end
end, {})

---Loads Telescope and runs passed func
---@param func string
---@param opts table|nil
---@param mod string|nil
---@return function
local function load_telescope_run_func(func, opts, mod)
	opts = opts and opts or {}
	mod = mod and mod or "telescope.builtin"
	return function(_)
		vim.cmd.TelescopeLoad()
		vim.cmd.IconsLoad()
		require(mod)[func](opts)
	end
end

vim.api.nvim_create_user_command("TelescopeFiles", load_telescope_run_func("find_files"), {})
vim.api.nvim_create_user_command("TelescopeGitFiles", load_telescope_run_func("git_files"), {})
vim.api.nvim_create_user_command("TelescopeGrep", load_telescope_run_func("live_grep"), {})
vim.api.nvim_create_user_command("TelescopeHelp", load_telescope_run_func("help_tags"), {})
vim.api.nvim_create_user_command(
	"TelescopeBuffers",
	load_telescope_run_func("buffers", { ignore_current_buffer = true }),
	{}
)
vim.api.nvim_create_user_command("TelescopeKeymaps", load_telescope_run_func("keymaps"), {})
vim.api.nvim_create_user_command("TelescopeReferences", load_telescope_run_func("lsp_references"), {})
vim.api.nvim_create_user_command("TelescopeDocumentSymbols", load_telescope_run_func("lsp_document_symbols"), {})
vim.api.nvim_create_user_command("TelescopeWorkspaceSymbols", load_telescope_run_func("lsp_workspace_symbols"), {})
vim.api.nvim_create_user_command("TelescopeDiagnostics", load_telescope_run_func("diagnostics"), {})
vim.api.nvim_create_user_command("TelescopeImplementations", load_telescope_run_func("lsp_implementations"), {})
vim.api.nvim_create_user_command("TelescopeDefinitions", load_telescope_run_func("lsp_definitions"), {})
vim.api.nvim_create_user_command("TelescopeTypeDefinitions", load_telescope_run_func("lsp_type_definitions"), {})
vim.api.nvim_create_user_command("TelescopeGitBranches", load_telescope_run_func("git_branches"), {})
vim.api.nvim_create_user_command("TelescopeGitStash", load_telescope_run_func("git_stash"), {})
vim.api.nvim_create_user_command("TelescopeTreesitter", load_telescope_run_func("treesitter"), {})
vim.api.nvim_create_user_command("TelescopeNoice", function()
	vim.cmd.NoiceLoad()
	vim.cmd.TelescopeLoad()
	vim.cmd.Telescope("noice")
end, {})
vim.api.nvim_create_user_command("TelescopeNotify", function()
	vim.cmd.NotifyLoad()
	vim.cmd.TelescopeLoad()
	vim.cmd.Telescope("notify")
end, {})

vim.keymap.set("n", "<leader>pf", "<cmd>TelescopeFiles<CR>", { desc = "Telescope Find Files" })
vim.keymap.set("n", "<leader>pp", "<cmd>TelescopeGitFiles<CR>", { desc = "Telescope Git Files" })
vim.keymap.set("n", "<leader>pg", "<cmd>TelescopeGrep<CR>", { desc = "Telescope Grep" })
vim.keymap.set("n", "<leader>ph", "<cmd>TelescopeHelp<CR>", { desc = "Telescope Help" })
vim.keymap.set("n", "<leader>pb", "<cmd>TelescopeBuffers<CR>", { desc = "Telescope Buffers" })
vim.keymap.set("n", "<leader>pk", "<cmd>TelescopeKeymaps<CR>", { desc = "Telescope Keymaps" })
-- vim.keymap.set("n", "<leader>gb", "<cmd>TelescopeGitBranches<CR>", { desc = "Telescope Git Branches" })
-- vim.keymap.set("n", "<leader>gs", "<cmd>TelescopeGitStash<CR>", { desc = "Telescope Git Stash" })
vim.keymap.set("n", "<leader>pt", "<cmd>TelescopeTreesitter<CR>", { desc = "Telescope Treesitter" })
vim.keymap.set("n", "<leader>pn", "<cmd>TelescopeNoice<CR>", { desc = "Telescope Noice" })
vim.keymap.set("n", "<leader>pN", "<cmd>TelescopeNotify<CR>", { desc = "Telescope Notify" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		vim.keymap.set(
			"n",
			"<leader>ps",
			"<cmd>TelescopeDocumentSymbols<CR>",
			{ desc = "Telescope Document Symbols", buffer = ev.buf }
		)
		vim.keymap.set(
			"n",
			"<leader>pw",
			"<cmd>TelescopeWorkspaceSymbols<CR>",
			{ desc = "Telescope Workspace Symobls", buffer = ev.buf }
		)
		vim.keymap.set("n", "gd", "<cmd>TelescopeDefinitions<CR>", { desc = "Telescope Definitions", buffer = ev.buf })
		vim.keymap.set("n", "gr", "<cmd>TelescopeReferences<CR>", { desc = "Telescope References", buffer = ev.buf })
		vim.keymap.set(
			"n",
			"gi",
			"<cmd>TelescopeImplementations<CR>",
			{ desc = "Telescope Implementations", buffer = ev.buf }
		)
		vim.keymap.set(
			"n",
			"gt",
			"<cmd>TelescopeTypeDefinitions<CR>",
			{ desc = "Telescope Type Definitions", buffer = ev.buf }
		)
		vim.keymap.set(
			"n",
			"<leader>pd",
			"<cmd>TelescopeDiagnostics<CR>",
			{ desc = "Telescope Diagnostics", buffer = ev.buf }
		)
	end,
})
