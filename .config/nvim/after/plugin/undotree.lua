vim.o.undofile = true
vim.g.undodir = vim.fn.stdpath("data") .. "/undo"
vim.g.undotree_DiffCommand = vim.fn.has("win32") == 1 and "FC" or "diff"
vim.g.undotree_SetFocusWhenToggle = 1

vim.keymap.set("n", "<leader>u", "<cmd>UndotreeToggle<CR>", { desc = "Toggle Undotree" })
