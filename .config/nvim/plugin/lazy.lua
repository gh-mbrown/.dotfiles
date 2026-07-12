vim.pack.add({
    GIT_ROOT .. "folke/lazy.nvim"
})

require("lazy").setup({
    spec = {
        { import = "plugins" },
    },
    checker = {
        enabled = true,
        notify = false,
    }
})

vim.keymap.set("n", "<leader>ll", vim.cmd.Lazy)
vim.keymap.set("n", "<leader>lp", function()
    vim.cmd.Lazy("profile")
end)
vim.keymap.set("n", "<leader>lu", function()
    vim.cmd.Lazy("update")
end)
vim.keymap.set("n", "<leader>lx", function()
    vim.cmd.Lazy("clean")
end)
