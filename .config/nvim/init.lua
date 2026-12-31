_G.ignore_files = {
	"undotree",
	"git",
	"gitcommit",
	"help",
	"qf",
	"query",
	"diff",
	"directory",
}

vim.g.mapleader = " "

require("options")
require("keymaps")
require("autocmds")
vim.cmd.colorscheme("nord")
