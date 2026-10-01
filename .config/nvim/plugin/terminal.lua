vim.pack.add({
	{ src = _G.git_root .. "akinsho/toggleterm.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("TermLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("toggleterm.nvim")
	require("toggleterm").setup({
		direction = "tab",
	})
end, {})

vim.api.nvim_create_user_command("TermToggle", function()
	vim.cmd.TermLoad()
	vim.cmd.ToggleTerm()
end, {})

vim.api.nvim_create_user_command("TermCreate", function()
	vim.cmd.TermLoad()
	vim.cmd.TermNew()
end, {})

vim.api.nvim_create_user_command("TermChoose", function()
	vim.cmd.TermLoad()
	vim.cmd.FilesClose()
	vim.cmd.PickLoad()
	vim.cmd.TermSelect()
end, {})

vim.api.nvim_create_user_command("TermRename", function()
	vim.cmd.TermLoad()
	vim.cmd.FilesClose()
	vim.cmd.PickLoad()
	vim.cmd.ToggleTermSetName()
end, {})
