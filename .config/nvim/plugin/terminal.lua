vim.pack.add({
	{ src = _G.git_root .. "akinsho/toggleterm.nvim" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd("TermOpen", {
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})

local loaded = false
vim.api.nvim_create_user_command("TerminalLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("toggleterm.nvim")
	local t, hi = pcall(require, "rose-pine.plugins.toggleterm")
	require("toggleterm").setup({
		direction = "tab",
		hide_numbers = false,
		open_mapping = nil,
		highlights = t and hi or nil,
	})
end, {})

vim.api.nvim_create_user_command("TerminalToggle", function()
	vim.cmd.TerminalLoad()
	vim.cmd.ToggleTerm()
end, {})

vim.api.nvim_create_user_command("TerminalNew", function()
	vim.cmd.TerminalLoad()
	vim.cmd.TermNew()
end, {})

vim.api.nvim_create_user_command("TerminalSelect", function()
	vim.cmd.TerminalLoad()
	vim.cmd.TermSelect()
end, {})

vim.api.nvim_create_user_command("TerminalName", function()
	vim.cmd.TerminalLoad()
	vim.cmd.ToggleTermSetName()
end, {})

vim.keymap.set({ "n", "t" }, "<M-`>", "<cmd>TerminalToggle<CR>", { desc = "Toggle Current Terminal" })
vim.keymap.set({ "n", "t" }, "<M-n>", "<cmd>TerminalNew<CR>", { desc = "New Terminal" })
vim.keymap.set({ "n", "t" }, "<M-s>", "<cmd>TerminalSelect<CR>", { desc = "Select Terminal" })
vim.keymap.set({ "n", "t" }, "<M-a>", "<cmd>TerminalName<CR>", { desc = "Name Terminal" })
