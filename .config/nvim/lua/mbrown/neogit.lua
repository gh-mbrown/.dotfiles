local loaded = false
vim.api.nvim_create_user_command("NeogitLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("neogit")
	vim.cmd.packadd("diffview.nvim")
	vim.cmd.TelescopeLoad()
	require("neogit").setup({
		integrations = {
			telescope = true,
			diffview = true,
		},
	})
end, {})

---Load Neogit and run passed func
---@param func string
---@param opts table|nil
---@return function
local function load_neogit_run_func(func, opts)
	opts = opts and opts or {}
	return function()
		vim.cmd.NeogitLoad()
		require("neogit")[func](opts)
	end
end

vim.api.nvim_create_user_command("NeogitOpen", load_neogit_run_func("open"), {})
vim.api.nvim_create_user_command("NeogitLog", load_neogit_run_func("open", { "log" }), {})
vim.api.nvim_create_user_command("NeogitStash", load_neogit_run_func("open", { "stash" }), {})
vim.api.nvim_create_user_command("NeogitPull", load_neogit_run_func("open", { "pull" }), {})
vim.api.nvim_create_user_command("NeogitPush", load_neogit_run_func("open", { "push" }), {})
vim.api.nvim_create_user_command("NeogitCommit", load_neogit_run_func("open", { "commit" }), {})
vim.api.nvim_create_user_command("NeogitDiff", load_neogit_run_func("open", { "diff" }), {})
vim.api.nvim_create_user_command("NeogitBranch", load_neogit_run_func("open", { "branch" }), {})

vim.keymap.set("n", "<leader>gg", "<cmd>NeogitOpen<CR>", { desc = "Neogit Open" })
vim.keymap.set("n", "<leader>gl", "<cmd>NeogitLog<CR>", { desc = "Neogit Log" })
vim.keymap.set("n", "<leader>gs", "<cmd>NeogitStash<CR>", { desc = "Neogit Stash" })
vim.keymap.set("n", "<leader>gp", "<cmd>NeogitPull<CR>", { desc = "Neogit Pull" })
vim.keymap.set("n", "<leader>gP", "<cmd>NeogitPush<CR>", { desc = "Neogit Push" })
vim.keymap.set("n", "<leader>gc", "<cmd>NeogitCommit<CR>", { desc = "Neogit Commit" })
vim.keymap.set("n", "<leader>gd", "<cmd>NeogitDiff<CR>", { desc = "Neogit Diff" })
vim.keymap.set("n", "<leader>gb", "<cmd>NeogitBranch<CR>", { desc = "Neogit Branch" })
