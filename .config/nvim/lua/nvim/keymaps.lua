vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>rr", "<cmd>restart<CR>")
vim.keymap.set("n", "<leader>up", "<cmd>UpdatePlugins<CR>", {
    desc = "Update Plugins"
})
vim.keymap.set("n", "<leader>cp", "<cmd>CleanPlugins<CR>")
vim.keymap.set("n", "<leader>lp", "<cmd>ListPlugins<CR>")
vim.keymap.set("n", "<leader>bd", "<cmd>CloseBuffer<CR>", {
    desc = "Close Buffer"
})
vim.keymap.set("n", "<leader>bp", "<cmd>OpenPreviousBuffer<CR>", {
    desc = "Open Previous Buffer"
})
vim.keymap.set("n", "<leader>cl", "<cmd>checkhealth vim.lsp<CR>", {
    desc = "Check LSP Health"
})
vim.keymap.set("n", "<leader>ws", "<cmd>split<CR>", {
    desc = "Split Screen"
})
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<CR>", {
    desc = "Split Screen Vertical"
})
vim.keymap.set("n", "<leader>wq", "<cmd>close<CR>", {
    desc = "Close Window"
})
vim.keymap.set("n", "<leader>wt", "<cmd>tabclose<CR>", {
    desc = "Close Tab"
})
vim.keymap.set("n", "<leader>ii", "<cmd>Inspect<CR>")
vim.keymap.set("n", "<leader>tt", "<cmd>OpenTerminal<CR>")
vim.keymap.set("n", "<leader>tn", "<cmd>terminal<CR>")
vim.keymap.set("t", "<C-b>", "<C-\\><C-n>:OpenPreviousBuffer<CR>")
vim.keymap.set("t", "<C-x>", "<C-\\><C-n>:CloseBuffer<CR>")
vim.keymap.set("t", "<C-e><C-e>", "<C-\\><C-n>")
-- vim.keymap.set("i", "<CR>", function()
--     if vim.fn.pumvisible() == 1 then
--         return "<C-e><CR>"
--     end
--     local col = vim.fn.col(".")
--     local line = vim.fn.getline(".")
--     local before = line:sub(col - 1, col - 1)
--     local after = line:sub(col, col)
--
--     local pairs = {
--         ["{"] = "}",
--         ["("] = ")",
--         ["["] = "]",
--     }
--
--     if pairs[before] and after == pairs[before] then
--         return "<CR><Esc>O"
--     end
--     return "<CR>"
-- end, { expr = true })
vim.keymap.set("n", "<leader>mm", "<cmd>Messages<CR>")
vim.keymap.set("v", "<", "<gv", {
    desc = "Outdent"
})
vim.keymap.set("v", ">", ">gv", {
    desc = "Indent"
})
vim.keymap.set("n", "<", "<<", {
    desc = "Outdent"
})
vim.keymap.set("n", ">", ">>", {
    desc = "Indent"
})
vim.keymap.set("v", "p", "P", {
    desc = "Paste"
})
vim.keymap.set("n", "<C-n>", "<cmd>nohlsearch<CR>", {
    desc = "Clear Search"
})
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {
    desc = "Move Lines Down"
})
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {
    desc = "Move Lines Up"
})
vim.keymap.set("n", "J", function()
    vim.diagnostic.open_float()
end, {
    desc = "Hover Diagnostic Info"
})
