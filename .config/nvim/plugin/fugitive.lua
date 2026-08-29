vim.pack.add({
    { src = _G.git_root .. "tpope/vim-fugitive" },
}, {
    confirm = false,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "gitcommit",
    callback = function()
        vim.cmd.startinsert()
    end
})
vim.api.nvim_create_autocmd("FileType", {
    pattern = "gitcommit",
    callback = function(args)
        vim.keymap.set("i", "<C-c><C-c>", "<cmd>wq<CR>", { buffer = args.buf })
    end
})

vim.keymap.set("n", "<leader>gg", "<cmd>Git<CR>")
vim.keymap.set("n", "<leader>gb", "<cmd>Git blame<CR>")
vim.keymap.set("n", "<leader>gl", "<cmd>Git --paginate log<CR>")
vim.keymap.set("n", "<leader>gD", "<cmd>Git --paginate diff<CR>")
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>")
vim.keymap.set("n", "<leader>gm", "<cmd>Git mergetool<CR>")
vim.keymap.set("n", "<leader>gt", "<cmd>Git difftool<CR>")
vim.keymap.set("n", "<leader>gp", "<cmd>Git pull --rebase<CR>")
vim.keymap.set("n", "<leader>gP", "<cmd>Git push<CR>")
vim.keymap.set("n", "<leader>gc", function()
    local branch = vim.fn.input("Branch Name: ")
    if not branch or branch == "" then return end
    vim.cmd.Git("checkout -b " .. branch)
    vim.cmd.Git("push -u origin " .. branch)
end)
vim.keymap.set("n", "<leader>gi", "<cmd>Git init<CR>")
