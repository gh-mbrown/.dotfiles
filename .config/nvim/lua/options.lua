vim.loader.enable()
vim.o.completeopt = "menuone,noinsert,fuzzy,nosort"
vim.o.complete = ".,w,b,kspell"
vim.o.pumborder = "rounded"
vim.o.pumheight = 10
vim.o.statusline = " %{empty(FugitiveHead()) ? '' : FugitiveHead() .. ' | '}%f%m%r%=%l|%2v "
vim.o.autoread = true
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
vim.o.laststatus = 3
vim.o.showtabline = 0
vim.o.number = true
vim.o.relativenumber = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.showmode = true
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
vim.o.splitright = true
vim.o.splitbelow = true
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_nvim_dir_plugin = 1
vim.g.loaded_2html_plugin = 1
vim.g.loaded_fzf = 1
vim.g.did_install_default_menus = 1
vim.g.loaded_gzip = 1
vim.g.loaded_getscript = 1
vim.g.loaded_getscriptPlugin = 1
vim.g.loaded_logiPat = 1
vim.g.loaded_matchit = 1
vim.g.loaded_nvim_zip_plugin = 1
vim.g.loaded_remote_plugins = 1
vim.g.loaded_rrhelper = 1
vim.g.loaded_tar = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_tutor_mode_plugin = 1
vim.g.loaded_vimball = 1
vim.g.loaded_vimballPlugin = 1
vim.g.loaded_zip = 1
vim.g.loaded_zipPlugin = 1
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
