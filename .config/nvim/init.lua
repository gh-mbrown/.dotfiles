_G.start_hrtime = vim.loop.hrtime()
_G.git_root = "https://github.com/"
vim.loader.enable()
vim.g.mapleader = " "
vim.g.localleader = "\\"

require("nvim")
