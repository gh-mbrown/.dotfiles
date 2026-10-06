vim.pack.add({
    {src = _G.git_root .. "sainnhe/everforest"}
}, {
    confirm = false
})

vim.o.background = "dark"
vim.g.everforest_background = "hard"
vim.g.everforest_better_performance = 1
vim.g.everforest_disable_italic_comment = 1
vim.g.everforest_ui_contrast = "high"
vim.g.everforest_diagnostic_virtual_text = "colored"
vim.cmd.colorscheme("everforest")
