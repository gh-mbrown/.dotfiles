local git_root = "https://github.com/"
local mini_root = git_root .. "nvim-mini/"
_G.ignore_files = {
	"undotree",
	"git",
	"gitcommit",
	"help",
	"qf",
	"query",
	"diff",
	"fugitive",
	"fugitiveblame",
	"oil",
	"mininotify",
	"minipick",
	"minifiles",
	"blink-cmp-menu",
	"blink-cmp-documentation",
	"blink-cmp-signature",
}
vim.loader.enable()
vim.g.mapleader = " "

-- Reading ShaDa (registers, marks, history) is slow: do it after the first draw
if vim.o.shadafile ~= "NONE" then
	local shada = vim.o.shada
	vim.o.shada = ""
	vim.api.nvim_create_autocmd("UIEnter", {
		once = true,
		callback = function()
			vim.defer_fn(function()
				vim.o.shada = shada
				vim.cmd("silent! rshada")
			end, 1)
		end,
	})
end

vim.o.undofile = true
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
vim.o.winborder = "bold"
vim.o.wrap = true
vim.o.guicursor = "n-v-c-i:block"
vim.o.splitright = true
vim.o.splitbelow = true
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_nvim_dir_plugin = 1
vim.g.loaded_2html_plugin = 1
vim.g.loaded_fzf = 1 -- Arch's /usr/share/vim/vimfiles fzf.vim (mini.pick is used instead)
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

-- Keymaps
vim.keymap.set("v", "<leader>y", '"+y', { desc = "Yank to register" })
vim.keymap.set("n", "<leader>rr", "<cmd>restart<CR>", { desc = "Restart Nvim" })
vim.keymap.set("n", "<leader>cl", "<cmd>checkhealth vim.lsp<CR>", { desc = "Check LSP Health" })
vim.keymap.set("n", "<leader>ws", "<cmd>split<CR>", { desc = "Split Screen" })
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<CR>", { desc = "Split Screen Vertical" })
vim.keymap.set("n", "<leader>wq", "<cmd>close<CR>", { desc = "Close Window" })
vim.keymap.set("n", "<leader>wc", "<cmd>only<CR>", { desc = "Close Not Current Windows" })
vim.keymap.set("n", "<leader>wt", "<cmd>tabclose<CR>", { desc = "Close Tab" })
vim.keymap.set("n", "<leader>ii", "<cmd>Inspect<CR>", { desc = "Inspect" })
vim.keymap.set("v", "<", "<gv", { desc = "Outdent" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent" })
vim.keymap.set("n", "<", "<<", { desc = "Outdent" })
vim.keymap.set("n", ">", ">>", { desc = "Indent" })
vim.keymap.set("v", "p", "P", { desc = "Paste" })
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move Lines Down", silent = true })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move Lines Up", silent = true })
vim.keymap.set("n", "<C-n>", "<cmd>nohlsearch<CR>", { desc = "Clear highlight search" })

-- Autocmds
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.hl_op()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "help",
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})

vim.api.nvim_create_autocmd("Filetype", {
	pattern = { "directory" },
	callback = function(ev)
		vim.bo[ev.buf].bufhidden = "wipe"
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		vim.keymap.set(
			{ "n", "x" },
			"<leader>ca",
			vim.lsp.buf.code_action,
			{ buffer = args.buf, desc = "Code Actions" }
		)
		vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = args.buf, desc = "Code Rename" })
		vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, { buffer = args.buf, desc = "Code Format" })
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = args.buf, desc = "LSP Hover" })
		vim.keymap.set("n", "J", vim.diagnostic.open_float, { desc = "Hover Diagnostic Info", buffer = args.buf })
		vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	once = true,
	callback = function()
		vim.diagnostic.config({
			virtual_text = {
				spacing = 4,
				source = "if_many",
				prefix = "●",
			},
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "✘",
					[vim.diagnostic.severity.WARN] = "▲",
					[vim.diagnostic.severity.INFO] = "⚠",
					[vim.diagnostic.severity.HINT] = "⚡",
				},
			},
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = {
				focusable = false,
				style = "minimal",
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
			},
		})
	end,
})

-- TODO: Fix this
vim.api.nvim_create_autocmd("TabLeave", {
	callback = function()
		if not vim.t.close_on_leave then
			return
		end
		local tab = vim.api.nvim_get_current_tabpage()
		vim.schedule(function()
			if vim.api.nvim_tabpage_is_valid(tab) and #vim.api.nvim_list_tabpages() > 1 then
				pcall(vim.cmd, vim.api.nvim_tabpage_get_number(tab) .. "tabclose")
			end
		end)
	end,
})
vim.api.nvim_create_autocmd("TabNewEntered", {
	command = "CloseOnLeave",
})

vim.api.nvim_create_user_command("CloseOnLeave", function()
	vim.t.close_on_leave = true
end, {})

require("mbrown")

vim.pack.add({
	{ src = git_root .. "catppuccin/nvim", name = "catppuccin" },
	{ src = mini_root .. "mini.bufremove" },
	{ src = mini_root .. "mini.cmdline" },
	{ src = mini_root .. "mini.files" },
	{ src = mini_root .. "mini.icons" },
	{ src = mini_root .. "mini.input" },
	{ src = mini_root .. "mini.notify" },
	{ src = mini_root .. "mini.pick" },
	{ src = mini_root .. "mini.extra" },
	{ src = mini_root .. "mini.statusline" },
	{ src = git_root .. "saghen/blink.cmp", version = vim.version.range("1.*") },
	{ src = git_root .. "rafamadriz/friendly-snippets" },
	{ src = git_root .. "stevearc/conform.nvim" },
	{ src = git_root .. "tpope/vim-fugitive" },
	{ src = git_root .. "lewis6991/gitsigns.nvim" },
	{ src = git_root .. "smoka7/hop.nvim" },
	{ src = git_root .. "neovim/nvim-lspconfig" },
	{ src = git_root .. "windwp/nvim-autopairs" },
	{ src = git_root .. "akinsho/toggleterm.nvim" },
	{ src = git_root .. "numToStr/Navigator.nvim" },
	{ src = git_root .. "nvim-treesitter/nvim-treesitter" },
	{ src = git_root .. "mbbill/undotree" },
	{ src = git_root .. "rose-pine/neovim", name = "rose-pine" },
}, {
	confirm = false,
	load = function() end,
})

vim.cmd.colorscheme("rose-pine")
