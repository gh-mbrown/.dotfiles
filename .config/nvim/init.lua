_G.git_root = "https://github.com/"
_G.mini_root = _G.git_root .. "nvim-mini/"
_G.ignore_files = {
	"undotree",
	"git",
	"gitcommit",
	"help",
	"qf",
	"mininotify",
	"minipick",
	"minifiles",
	"query",
	"diff",
	"fugitive",
	"ministarter",
}
vim.loader.enable()
vim.g.mapleader = " "

vim.o.undofile = true
vim.o.autoread = true
vim.o.laststatus = 2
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
vim.o.cursorline = true
vim.o.pumborder = "bold"
vim.o.pumheight = 10
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_2html_plugfalsein = 1
vim.g.did_install_default_menus = 1
vim.g.loaded_gzip = 1
vim.g.loaded_getscript = 1
vim.g.loaded_getscriptPlugin = 1
vim.g.loaded_logiPat = 1
vim.g.loaded_matchit = 1
vim.g.loaded_nvim_dir_plugin = 1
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
vim.keymap.set("t", "<esc>", "<C-\\><C-n>", { desc = "To Normal Mode" })
vim.keymap.set("v", "<", "<gv", { desc = "Outdent" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent" })
vim.keymap.set("n", "<", "<<", { desc = "Outdent" })
vim.keymap.set("n", ">", ">>", { desc = "Indent" })
vim.keymap.set("v", "p", "P", { desc = "Paste" })
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move Lines Down", silent = true })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move Lines Up", silent = true })
vim.keymap.set("n", "<C-n>", function()
	if vim.fn.getqflist({ winid = 0 }).winid == 0 then
		return "<cmd>nohlsearch<CR>"
	end

	vim.schedule(function()
		local ok = pcall(vim.cmd, "cnext")
		if ok then
			return
		end

		vim.cmd("cfirst")
		vim.cmd("normal! zz")
	end)
	return ""
end, { expr = true, desc = "Next Quickfix Item Or Clear Search" })

vim.keymap.set("n", "<C-p>", function()
	if vim.fn.getqflist({ winid = 0 }).winid == 0 then
		return "<C-p>"
	end

	vim.schedule(function()
		local ok = pcall(vim.cmd, "cprev")
		if ok then
			return
		end

		vim.cmd("clast")
		vim.cmd("normal! zz")
	end)
	return ""
end, { expr = true, desc = "Prev Quickfix Item" })

vim.keymap.set("n", "<C-x>", function()
	return vim.fn.getqflist({ winid = 0 }).winid ~= 0 and "<cmd>cclose<CR>" or "<C-x>"
end, { expr = true, desc = "Close Quickfix" })

-- Autocmds
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "help",
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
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
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definiton", buffer = args.buf })
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Goto Implementations", buffer = args.buf })
		vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, { desc = "Goto Type Definition", buffer = args.buf })
		vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Goto References", buffer = args.buf })
		vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })

		local ok, cmp = pcall(require, "blink.cmp")
		if ok then
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			local capabilities = vim.lsp.protocol.make_client_capabilities()
			capabilities = vim.tbl_deep_extend("force", capabilities, cmp.get_lsp_capabilities({}, false))
			capabilities = vim.tbl_deep_extend("force", capabilities, {
				textDocument = {
					foldingRange = {
						dynamicRegistration = false,
						lineFoldingOnly = true,
					},
				},
			})
			vim.lsp.config(client.name, {
				capabilities = capabilities,
			})
		end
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
