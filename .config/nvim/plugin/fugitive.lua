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
local function load_fugitive()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("vim-fugitive")
end

vim.keymap.set("n", "<leader>gg", function()
	load_fugitive()
	vim.cmd.CloseFileExplorer()
	vim.cmd.Git()
end, { desc = "Open Fugitive Interface" })
vim.keymap.set("n", "<leader>gl", function()
	load_fugitive()
	vim.cmd.CloseFileExplorer()
	vim.cmd.Git("--paginate log")
end, { desc = "Open Git Log" })
vim.keymap.set("n", "<leader>gb", function()
	load_fugitive()
	vim.cmd.CloseFileExplorer()
	vim.cmd.Git("blame")
end, { desc = "Open Git Blame" })
vim.keymap.set("n", "<leader>gd", function()
	load_fugitive()
	vim.cmd.CloseFileExplorer()
	vim.cmd.Git("--paginate diff")
end, { desc = "Open Git Diff" })
vim.keymap.set("n", "<leader>gm", function()
	load_fugitive()
	vim.cmd.CloseFileExplorer()
	vim.cmd.Git("mergetool")
end, { desc = "Open Git Mergetool" })
vim.keymap.set("n", "<leader>gD", function()
	load_fugitive()
	vim.cmd.CloseFileExplorer()
	vim.cmd.Git("difftool")
end, { desc = "Open Git Difftool" })
vim.keymap.set("n", "<leader>gs", function()
	load_fugitive()
	vim.cmd.CloseFileExplorer()
	vim.cmd.Git("Gvdiffsplit")
end, { desc = "Open Git Diff Split" })
vim.keymap.set("n", "<leader>gp", function()
	load_fugitive()
	vim.cmd.Git("pull --rebase")
end, { desc = "Git Pull Rebase" })
vim.keymap.set("n", "<leader>gP", function()
	load_fugitive()
	vim.cmd.Git("pull --rebase")
	vim.cmd.Git("push")
end, { desc = "Git Push" })
