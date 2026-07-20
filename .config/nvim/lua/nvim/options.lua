vim.o.mouse = "a"
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.cindent = true
vim.opt.cinoptions = {
    "g0",
    "N-s",
    "t0",
    "(0",
}
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.splitbelow = true
vim.o.showmode = true
vim.o.splitright = true
vim.o.incsearch = true
vim.o.hlsearch = true
vim.o.termguicolors = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.backup = false
vim.o.scrolloff = 8
vim.o.signcolumn = "yes"
vim.opt.isfname:append("@-@")
vim.o.updatetime = 50
vim.o.winborder = "rounded"
vim.o.wrap = true
vim.o.guicursor = "n-v-c-i:block"
vim.g.netrw_bufsettings = "noma nomod nu nobl nowrap ro"
vim.g.loaded_fzf = 1
vim.g.loaded_skim = 1
vim.o.autocomplete = true
vim.opt.complete:append("o")
vim.opt.completeopt = { "menuone", "noinsert", "popup", "fuzzy" }
vim.o.pumborder = "rounded"
vim.o.pumheight = 10
vim.o.wildoptions = "pum,fuzzy"
vim.o.wildmode = "noselect:lastused,full"
vim.o.wildignorecase = true
