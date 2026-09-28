vim.pack.add({
	{ src = _G.git_root .. "tpope/vim-fugitive" },
}, {
	confirm = false,
})

vim.api.nvim_create_user_command("FugitiveOpen", function()
	vim.cmd.FilesClose()
	vim.cmd.Git()
end, {})

vim.api.nvim_create_user_command("FugitiveLog", function()
	vim.cmd.FilesClose()
	vim.cmd.Git("--paginate log")
end, {})

vim.api.nvim_create_user_command("FugitiveBlame", function()
	vim.cmd.FilesClose()
	vim.cmd.Git("blame")
end, {})

vim.api.nvim_create_user_command("FugitiveDiff", function()
	vim.cmd.FilesClose()
	vim.cmd.Git("--paginate diff")
end, {})

vim.api.nvim_create_user_command("FugitiveMergeTool", function()
	vim.cmd.FilesClose()
	vim.cmd.Git("mergetool")
end, {})

vim.api.nvim_create_user_command("FugitiveDiffTool", function()
	vim.cmd.FilesClose()
	vim.cmd.Git("difftool")
end, {})

vim.api.nvim_create_user_command("FugitiveDiffSplit", function()
	vim.cmd.FilesClose()
	vim.cmd.Gvdiffsplit()
end, {})

vim.api.nvim_create_user_command("FugitivePull", function()
	vim.cmd.Git("pull --rebase")
end, {})

vim.api.nvim_create_user_command("FugitivePush", function()
	vim.cmd.FugitivePull()
	vim.cmd.Git("push")
end, {})
