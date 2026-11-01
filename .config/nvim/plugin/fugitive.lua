vim.pack.add({
	{ src = _G.git_root .. "tpope/vim-fugitive" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "gitcommit",
	callback = function()
		vim.cmd.startinsert()
		local buf = vim.api.nvim_get_current_buf()
		vim.keymap.set("i", "<C-c><C-c>", "<cmd>wq<CR>", { desc = "Saves And Exits Gitcommit", buf = buf })
	end,
})

vim.api.nvim_create_autocmd("BufLeave", {
	pattern = "gitcommit",
	callback = function()
		local buf = vim.api.nvim_get_current_buf()
		vim.keymap.del("i", "<C-c><C-c>", { buf = buf })
	end,
})

local loaded = false
vim.api.nvim_create_user_command("FugitiveLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("vim-fugitive")
end, {})

vim.api.nvim_create_user_command("FugitiveOpen", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git()
end, {})

vim.api.nvim_create_user_command("FugitiveLog", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("--paginate log")
end, {})

vim.api.nvim_create_user_command("FugitiveBlame", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("blame")
end, {})

vim.api.nvim_create_user_command("FugitiveDiff", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("--paginate diff")
end, {})

vim.api.nvim_create_user_command("FugitiveMergeTool", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("mergetool")
end, {})

vim.api.nvim_create_user_command("FugitiveDiffTool", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("difftool")
end, {})

vim.api.nvim_create_user_command("FugitiveDiffSplit", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Gvdiffsplit()
end, {})

vim.api.nvim_create_user_command("FugitivePull", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("pull --rebase")
end, {})

vim.api.nvim_create_user_command("FugitivePush", function()
	vim.cmd.FugitivePull()
	vim.cmd.Git("push")
end, {})

vim.keymap.set("n", "<leader>gg", "<cmd>FugitiveOpen<CR>", { desc = "Open Fugitive" })
vim.keymap.set("n", "<leader>gl", "<cmd>FugitiveLog<CR>", { desc = "Open Fugitive Log" })
vim.keymap.set("n", "<leader>gb", "<cmd>FugitiveBlame<CR>", { desc = "Open Fugitive Blame" })
vim.keymap.set("n", "<leader>gd", "<cmd>FugitiveDiff<CR>", { desc = "Open Fugitive Diff" })
vim.keymap.set("n", "<leader>gm", "<cmd>FugitiveMergeTool<CR>", { desc = "Open Fugitive Merge Tool" })
vim.keymap.set("n", "<leader>gD", "<cmd>FugitiveDiffTool<CR>", { desc = "Open Fugitive Diff Tool" })
vim.keymap.set("n", "<leader>gs", "<cmd>FugitiveDiffSplit<CR>", { desc = "Open Fugitive Diff Split" })
vim.keymap.set("n", "<leader>gp", "<cmd>FugitivePull<CR>", { desc = "Fugitive Pull" })
vim.keymap.set("n", "<leader>gP", "<cmd>FugitivePush<CR>", { desc = "Fugitive Push" })
