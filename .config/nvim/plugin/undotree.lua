vim.pack.add({
	{ src = _G.git_root .. "mbbill/undotree" },
}, {
	confirm = false,
	load = function() end,
})

vim.g.undotree_DiffCommand = vim.fn.has("win32") == 1 and "FC" or "diff"
vim.g.undotree_SetFocusWhenToggle = 1
vim.g.undotree_WindowLayout = 2
vim.o.undofile = true
vim.o.undodir = vim.fn.stdpath("data") .. "/undo"

local loaded = false
vim.api.nvim_create_user_command("UndoLoad", function()
	if loaded then
		return
	end
	loaded = true
	vim.cmd.packadd("undotree")
end, {})

vim.api.nvim_create_user_command("UndoToggle", function()
	vim.cmd.UndoLoad()
	vim.cmd.UndotreeToggle()
end, {})

vim.keymap.set("n", "<leader>uu", "<cmd>UndoToggle<CR>", { desc = "Undotree Toggle" })
