return {
    "christoomey/vim-tmux-navigator",
    event = "BufEnter",
    cond = not vim.g.vscode,
}