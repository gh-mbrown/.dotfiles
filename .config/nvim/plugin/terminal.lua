require("utils.pack").add({
	{ src = _G.git_root .. "akinsho/toggleterm.nvim" },
})

---Loads ToggleTerm and runs the passed function
---@param func fun()
local function load_term_run_func(func)
	vim.cmd.TerminalLoad()
	func()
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

vim.api.nvim_create_user_command("TerminalToggle", function()
	load_term_run_func(vim.cmd.ToggleTerm)
end, {})

vim.api.nvim_create_user_command("TerminalSelect", function()
	load_term_run_func(vim.cmd.TermSelect)
end, {})

vim.api.nvim_create_user_command("TerminalNew", function()
	load_term_run_func(vim.cmd.TermNew)
end, {})

vim.api.nvim_create_user_command("TerminalRename", function()
	load_term_run_func(vim.cmd.ToggleTermSetName)
end, {})

vim.keymap.set("n", "<M-`>", "<cmd>TerminalToggle<CR>", { desc = "Terminal Toggle" })
vim.keymap.set("n", "<leader>ts", "<cmd>TerminalSelect<CR>", { desc = "Terminal Select" })
vim.keymap.set("n", "<leader>tn", "<cmd>TerminalNew<CR>", { desc = "Terminal New" })
vim.keymap.set("n", "<leader>tr", "<cmd>TerminalRename<CR>", { desc = "Terminal Rename" })
