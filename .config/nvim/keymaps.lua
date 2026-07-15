vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>rr", vim.cmd.restart)
vim.keymap.set("n", "<leader>up", vim.cmd.UpdatePlugins, {
    desc = "Update Plugins"
})
vim.keymap.set("n", "<leader>cp", vim.cmd.CleanPlugins)
vim.keymap.set("n", "<leader>lp", vim.cmd.ListPlugins)
vim.keymap.set("n", "<leader>bd", vim.cmd.CloseBuffer, {
    desc = "Close Buffer"
})
vim.keymap.set("n", "<leader>bp", vim.cmd.OpenPreviousBuffer, {
    desc = "Open Previous Buffer"
})
vim.keymap.set("n", "<leader>fX", function ()
    local buf = vim.fn.expand("%")
    vim.cmd.OpenPreviousBuffer()
    vim.fs.rm(buf, {})
end)
vim.keymap.set("n", "<leader>fr", function ()
    local bufnr = vim.api.nvim_get_current_buf()
    vim.ui.input({ prompt = "New File Name: "}, function (name)
        if name then
            vim.api.nvim_buf_set_name(bufnr, name)
        end
    end)
end)
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)
vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, {
    desc = "Rename Action"
})
vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, {
    desc = "Format Code"
})
vim.keymap.set("n", "<leader>cl", function() vim.cmd.checkhealth("vim.lsp") end, {
    desc = "Check LSP Health"
})
vim.keymap.set("n", "<leader>ws", vim.cmd.split, {
    desc = "Split Screen"
})
vim.keymap.set("n", "<leader>wv", vim.cmd.vsplit, {
    desc = "Split Screen Vertical"
})
vim.keymap.set("n", "<leader>wq", vim.cmd.close, {
    desc = "Close Window"
})
vim.keymap.set("n", "<leader>wt", vim.cmd.tabclose, {
    desc = "Close Tab"
})
vim.keymap.set("n", "<leader>ii", vim.cmd.Inspect)
vim.keymap.set("n", "<leader>tt", vim.cmd.OpenTerminal)
vim.keymap.set("n", "<leader>tn", vim.cmd.terminal)
vim.keymap.set("t", "<C-b>", vim.cmd.OpenPreviousBuffer)
vim.keymap.set("t", "<C-x>", vim.cmd.CloseBuffer)
vim.keymap.set("t", "<C-e><C-e>", "<C-\\><C-n>")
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
vim.keymap.set("n", "<C-n>", vim.cmd.nohlsearch, {
    desc = "Clear Search"
})
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {
    desc = "Move Lines Down"
})
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {
    desc = "Move Lines Up"
})
vim.keymap.set("n", "K", vim.lsp.buf.hover, {
    desc = "Hover LSP Info"
})
vim.keymap.set("n", "J", vim.diagnostic.open_float, {
    desc = "Hover Diagnostic Info"
})
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = "*.go",
    once = true,
    callback = function(args)
        vim.keymap.set("n", "<leader>bse", "oif err != nil {\nreturn err\n}<Esc>", {
            buf = args.bufnr,
            desc = "Go: Add Error Check"
        })
    end
})
