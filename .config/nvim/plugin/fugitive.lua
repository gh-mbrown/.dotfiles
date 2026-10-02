vim.pack.add({
	{ src = _G.git_root .. "tpope/vim-fugitive" },
}, {
	confirm = false,
	load = function() end,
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
	vim.cmd.FilesClose()
	vim.cmd.Git()
end, {})

vim.api.nvim_create_user_command("FugitiveLog", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.FilesClose()
	vim.cmd.Git("--paginate log")
end, {})

vim.api.nvim_create_user_command("FugitiveBlame", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.FilesClose()
	vim.cmd.Git("blame")
end, {})

vim.api.nvim_create_user_command("FugitiveDiff", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.FilesClose()
	vim.cmd.Git("--paginate diff")
end, {})

vim.api.nvim_create_user_command("FugitiveMergeTool", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.FilesClose()
	vim.cmd.Git("mergetool")
end, {})

vim.api.nvim_create_user_command("FugitiveDiffTool", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.FilesClose()
	vim.cmd.Git("difftool")
end, {})

vim.api.nvim_create_user_command("FugitiveDiffSplit", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.FilesClose()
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
