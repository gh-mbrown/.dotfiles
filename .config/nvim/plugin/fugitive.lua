vim.pack.add({
	{ src = _G.git_root .. "tpope/vim-fugitive" },
}, {
	confirm = false,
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

local function close_file_ex()
	local loaded, files = pcall(require, "mini.files")
	if loaded and files.get_explorer_state() then
		files.close()
	end
end

vim.keymap.set("n", "<leader>gg", function()
	close_file_ex()
	vim.cmd.Git()
end, { desc = "Open Fugitive Interface" })
vim.keymap.set("n", "<leader>gl", function()
	close_file_ex()
	vim.cmd.Git("--paginate log")
end, { desc = "Open Git Log" })
vim.keymap.set("n", "<leader>gb", function()
	close_file_ex()
	vim.cmd.Git("blame")
end, { desc = "Open Git Blame" })
vim.keymap.set("n", "<leader>gd", function()
	close_file_ex()
	vim.cmd.Git("--paginate diff")
end)
vim.keymap.set("n", "<leader>gm", "<cmd>Git mergetool<CR>", { desc = "Open Git Mergetool" })
vim.keymap.set("n", "<leader>gD", "<cmd>Git difftool<CR>", { desc = "Open Git Difftool" })
vim.keymap.set("n", "<leader>gs", "<cmd>Gvdiffsplit<CR>", { desc = "Open Git Diff Split" })
vim.keymap.set("n", "<leader>gp", "<cmd>Git pull --rebase", { desc = "Git Pull Rebase" })
vim.keymap.set("n", "<leader>gP", function()
	vim.cmd.Git("pull --rebase")
	vim.cmd.Git("push")
end, { desc = "Git Push" })
