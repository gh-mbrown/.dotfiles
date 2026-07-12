vim.cmd.colorscheme("nord")
GIT_ROOT = "https://github.com/"
vim.g.mapleader = " "
vim.g.localleader = "\\"

require(vim.g.vscode and "code" or "nvim")
