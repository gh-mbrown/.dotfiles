vim.pack.add({
    { src = _G.git_root .. "nanotech/jellybeans.vim"}
}, {
    confirm = false
})
vim.g.jellybeans_overrides = {
    SignColumn = {
        guibg = "none"
    }
}
vim.cmd.colorscheme("jellybeans")
