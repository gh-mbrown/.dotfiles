vim.api.nvim_create_autocmd("FileType", {
	pattern = "gitcommit",
	callback = function()
		vim.cmd.startinsert()
		local buf = vim.api.nvim_get_current_buf()
		vim.keymap.set("i", "<C-c><C-c>", "<cmd>wq<CR>", { desc = "Saves And Exits Gitcommit", buf = buf })
	end,
})

---Loads Fugitive and runs the passed function
---@param func function()
---@param arg string|nil
local function load_git_run_func(func, arg)
	return function(_)
		vim.cmd.FugitiveLoad()
		func(arg)
	end
end

local loaded = false
vim.api.nvim_create_user_command("FugitiveLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("vim-fugitive")
end, {})

vim.api.nvim_create_user_command("FugitiveOpen", load_git_run_func(vim.cmd.Git), {})
vim.api.nvim_create_user_command("FugitiveLog", load_git_run_func(vim.cmd.Git, "log"))
vim.api.nvim_create_user_command("FugitiveBlame", load_git_run_func(vim.cmd.Git, "blame"), {})
vim.api.nvim_create_user_command("FugitiveMergeTool", load_git_run_func(vim.cmd.Git, "mergetool"), {})
vim.api.nvim_create_user_command("FugitiveDiffSplit", load_git_run_func(vim.cmd.Gvdiffsplit), {})
vim.api.nvim_create_user_command("FugitivePull", load_git_run_func(vim.cmd.Git, "pull --rebase"), {})
vim.api.nvim_create_user_command("FugitivePush", load_git_run_func(vim.cmd.Git, "push"), {})

-- vim.keymap.set("n", "<leader>gg", "<cmd>FugitiveOpen<CR>", { desc = "Fugitive" })
-- vim.keymap.set("n", "<leader>gc", "<cmd>FugitiveLog<CR>", { desc = "Fugitive Log" })
-- vim.keymap.set("n", "<leader>gl", "<cmd>FugitiveBlame<CR>", { desc = "Fugitive Blame" })
-- vim.keymap.set("n", "<leader>gm", "<cmd>FugitiveMergeTool<CR>", { desc = "Fugitive Merge Tool" })
-- vim.keymap.set("n", "<leader>gs", "<cmd>FugitiveDiffSplit<CR>", { desc = "Fugitive Diff Split" })
-- vim.keymap.set("n", "<leader>gp", "<cmd>FugitivePull<CR>", { desc = "Fugitive Pull" })
-- vim.keymap.set("n", "<leader>gP", "<cmd>FugitivePush<CR>", { desc = "Fugitive Push" })
