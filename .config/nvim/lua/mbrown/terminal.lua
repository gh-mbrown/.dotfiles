---Loads ToggleTerm and runs the passed function
---@param func function()
local function load_term_run_func(func)
	return function(_)
		vim.cmd.TerminalLoad()
		func()
	end
end

local loaded = false
vim.api.nvim_create_user_command("TerminalLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("toggleterm.nvim")
	require("toggleterm").setup({
		open_mapping = "<M-`>",
		hide_numbers = false,
		direction = "float",
		float_opts = {
			border = "bold",
			title_pos = "left",
		},
	})
end, {})

vim.api.nvim_create_user_command("TerminalToggle", load_term_run_func(vim.cmd.ToggleTerm), {})
vim.api.nvim_create_user_command("TerminalSelect", load_term_run_func(vim.cmd.TermSelect), {})
vim.api.nvim_create_user_command("TerminalNew", load_term_run_func(vim.cmd.TermNew), {})
vim.api.nvim_create_user_command("TerminalRename", load_term_run_func(vim.cmd.ToggleTermSetName), {})

vim.keymap.set("n", "<M-`>", "<cmd>TerminalToggle<CR>", { desc = "Terminal Toggle" })
vim.keymap.set("n", "<leader>ts", "<cmd>TerminalSelect<CR>", { desc = "Terminal Select" })
vim.keymap.set("n", "<leader>tn", "<cmd>TerminalNew<CR>", { desc = "Terminal New" })
vim.keymap.set("n", "<leader>tr", "<cmd>TerminalRename<CR>", { desc = "Terminal Rename" })
