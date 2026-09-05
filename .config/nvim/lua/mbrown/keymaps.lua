vim.keymap.set("v", "<leader>y", '"+y', { desc = "Yank to register" })
vim.keymap.set("n", "<leader>rr", "<cmd>restart<CR>", { desc = "Restart Nvim" })
vim.keymap.set("n", "<leader>xu", "<cmd>UpdatePlugins<CR>", {
	desc = "Update Plugins",
})
vim.keymap.set("n", "<leader>xc", "<cmd>CleanPlugins<CR>", { desc = "Clean Plugins" })
vim.keymap.set("n", "<leader>xl", "<cmd>ListPlugins<CR>", { desc = "List Plugins" })
vim.keymap.set("n", "<leader>bd", "<cmd>CloseBuffer<CR>", {
	desc = "Close Buffer",
})
vim.keymap.set("n", "<leader>bp", "<cmd>OpenPreviousBuffer<CR>", {
	desc = "Open Previous Buffer",
})
vim.keymap.set("n", "<leader>cl", "<cmd>checkhealth vim.lsp<CR>", {
	desc = "Check LSP Health",
})
vim.keymap.set("n", "<leader>ws", "<cmd>split<CR>", {
	desc = "Split Screen",
})
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<CR>", {
	desc = "Split Screen Vertical",
})
vim.keymap.set("n", "<leader>wq", "<cmd>close<CR>", {
	desc = "Close Window",
})
vim.keymap.set("n", "<leader>wt", "<cmd>tabclose<CR>", {
	desc = "Close Tab",
})
vim.keymap.set("n", "<leader>ii", "<cmd>Inspect<CR>", { desc = "Inspect" })
vim.keymap.set("n", "<M-t>", "<cmd>OpenTerminal<CR>", { desc = "Toggle Terminal" })
vim.keymap.set("n", "<M-T>", "<cmd>terminal<CR>", { desc = "New Terminal" })
vim.keymap.set("t", "<C-b>", "<C-\\><C-n><cmd>OpenPreviousBuffer<CR>", { desc = "Previous Buffer" })
vim.keymap.set("t", "<C-x>", "<C-\\><C-n><cmd>CloseBuffer<CR>", { desc = "Close Terminal" })
vim.keymap.set("t", "<C-e><C-e>", "<C-\\><C-n>", { desc = "To Normal Mode" })
vim.keymap.set("v", "<", "<gv", {
	desc = "Outdent",
})
vim.keymap.set("v", ">", ">gv", {
	desc = "Indent",
})
vim.keymap.set("n", "<", "<<", {
	desc = "Outdent",
})
vim.keymap.set("n", ">", ">>", {
	desc = "Indent",
})
vim.keymap.set("v", "p", "P", {
	desc = "Paste",
})
vim.keymap.set("n", "<C-n>", "<cmd>nohlsearch<CR>", {
	desc = "Clear Search",
})
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", {
	desc = "Move Lines Down",
	silent = true,
})
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", {
	desc = "Move Lines Up",
	silent = true,
})
