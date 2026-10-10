vim.pack.add({
    {src = _G.git_root .. "cocopon/iceberg.vim"}
}, {
    confirm = false
})

vim.cmd.colorscheme("iceberg")
