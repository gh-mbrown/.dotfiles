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
vim.keymap.set("n", "<leader>uu", function()
	if not loaded then
		loaded = true
		vim.cmd.packadd("undotree")
	end
	vim.cmd.CloseFileExplorer()
	vim.cmd.UndotreeToggle()
end, { desc = "Undotree Toggle" })
