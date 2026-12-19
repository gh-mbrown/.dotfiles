---Loads Navigator and then runs the passed function
---@param func function()
---@return function
local function load_navigator_run_func(func)
	return function(_)
		vim.cmd.NavigatorLoad()
		func()
	end
end

local loaded = false
vim.api.nvim_create_user_command("NavigatorLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("Navigator.nvim")

	require("Navigator").setup()
end, {})

vim.api.nvim_create_user_command("NavLeft", load_navigator_run_func(vim.cmd.NavigatorLeft), {})
vim.api.nvim_create_user_command("NavRight", load_navigator_run_func(vim.cmd.NavigatorRight), {})
vim.api.nvim_create_user_command("NavUp", load_navigator_run_func(vim.cmd.NavigatorUp), {})
vim.api.nvim_create_user_command("NavDown", load_navigator_run_func(vim.cmd.NavigatorDown), {})
vim.api.nvim_create_user_command("NavPrev", load_navigator_run_func(vim.cmd.NavigatorPrevious), {})

vim.keymap.set({ "n", "t" }, "<M-h>", "<cmd>NavLeft<CR>", { desc = "Move Left" })
vim.keymap.set({ "n", "t" }, "<M-j>", "<cmd>NavDown<CR>", { desc = "Move Down" })
vim.keymap.set({ "n", "t" }, "<M-k>", "<cmd>NavUp<CR>", { desc = "Move Up" })
vim.keymap.set({ "n", "t" }, "<M-l>", "<cmd>NavRight<CR>", { desc = "Move Right" })
vim.keymap.set({ "n", "t" }, "<M-p>", "<cmd>NavPrev<CR>", { desc = "Move Previous" })
