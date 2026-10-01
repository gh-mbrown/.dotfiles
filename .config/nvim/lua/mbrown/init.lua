vim.o.undofile = true
vim.o.autoread = true
vim.o.laststatus = 3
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
vim.o.winborder = "rounded"
vim.o.wrap = true
vim.o.guicursor = "n-v-c-i:block"
vim.o.pumborder = "rounded"
vim.o.pumheight = 10
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrw = 1
vim.g.loaded_2html_plugin = 1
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

vim.api.nvim_create_user_command("Restart", function()
	vim.env.MY_NVIM_RESTART = 1
	vim.cmd.restart()
end, {})

-- Keymaps
vim.keymap.set("v", "<leader>y", '"+y', { desc = "Yank to register" })
vim.keymap.set("n", "<leader>rr", "<cmd>Restart<CR>", { desc = "Restart Nvim" })
vim.keymap.set("n", "<leader>cl", "<cmd>checkhealth vim.lsp<CR>", { desc = "Check LSP Health" })
vim.keymap.set("n", "<leader>ws", "<cmd>split<CR>", { desc = "Split Screen" })
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<CR>", { desc = "Split Screen Vertical" })
vim.keymap.set("n", "<leader>wq", "<cmd>close<CR>", { desc = "Close Window" })
vim.keymap.set("n", "<leader>wt", "<cmd>tabclose<CR>", { desc = "Close Tab" })
vim.keymap.set("n", "<leader>ii", "<cmd>Inspect<CR>", { desc = "Inspect" })
vim.keymap.set("t", "<esc>", "<C-\\><C-n>", { desc = "To Normal Mode" })
vim.keymap.set("v", "<", "<gv", { desc = "Outdent" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent" })
vim.keymap.set("n", "<", "<<", { desc = "Outdent" })
vim.keymap.set("n", ">", ">>", { desc = "Indent" })
vim.keymap.set("v", "p", "P", { desc = "Paste" })
vim.keymap.set("n", "<C-n>", "<cmd>nohlsearch<CR>", { desc = "Clear Search" })
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move Lines Down", silent = true })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move Lines Up", silent = true })
vim.keymap.set("n", "<leader>fp", "<cmd>FilesOpenPWD<CR>", { desc = "Open File Explorer PWD" })
vim.keymap.set("n", "<leader>fo", "<cmd>FilesOpenCurrent<CR>", { desc = "Open File Explorer Current File" })
vim.keymap.set({ "n", "x" }, ":", "<cmd>CmdlineOpen<CR>", { desc = "Open Cmdline" })
vim.keymap.set("n", "<leader>bd", "<cmd>BufremoveDelete<CR>", { desc = "Delete Buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>BufremoveHide<CR>", { desc = "Hide Buffer" })
vim.keymap.set("t", "<C-x>", "<cmd>BufremoveDelete<CR>", { desc = "Delete Buffer" })
vim.keymap.set("n", "<leader>ff", "<cmd>PickFiles<CR>", { desc = "Pick Files" })
vim.keymap.set("n", "<leader>pf", "<cmd>PickGitFiles<CR>", { desc = "Pick Git Files" })
vim.keymap.set("n", "<leader>/", "<cmd>PickLiveGrep<CR>", { desc = "Pick Live Grep" })
vim.keymap.set("n", "<leader>ph", "<cmd>PickHelp<CR>", { desc = "Pick Help" })
vim.keymap.set("n", "<leader>pb", "<cmd>PickBuffers<CR>", { desc = "Pick Buffers" })
vim.keymap.set("n", "<leader>pd", "<cmd>PickDiagnostics<CR>", { desc = "Pick Diagnostics" })
vim.keymap.set("n", "<leader>pg", "<cmd>PickGitBranches<CR>", { desc = "Pick Git Branches" })
vim.keymap.set("n", "<leader>?", "<cmd>PickKeymaps<CR>", { desc = "Pick Keymaps" })
vim.keymap.set("n", "<leader>ps", "<cmd>PickDocumentSymbols<CR>", { desc = "Pick Symbols" })
vim.keymap.set("n", "<leader>pS", "<cmd>PickSymbolsLive<CR>", { desc = "Pick Symbols Live" })
vim.keymap.set("n", "<leader>pt", "<cmd>PickTreesitter<CR>", { desc = "Pick Treesitter" })
vim.keymap.set("n", "<leader>gg", "<cmd>FugitiveOpen<CR>", { desc = "Open Fugitive" })
vim.keymap.set("n", "<leader>gl", "<cmd>FugitiveLog<CR>", { desc = "Open Fugitive Log" })
vim.keymap.set("n", "<leader>gb", "<cmd>FugitiveBlame<CR>", { desc = "Open Fugitive Blame" })
vim.keymap.set("n", "<leader>gd", "<cmd>FugitiveDiff<CR>", { desc = "Open Fugitive Diff" })
vim.keymap.set("n", "<leader>gm", "<cmd>FugitiveMergeTool<CR>", { desc = "Open Fugitive Merge Tool" })
vim.keymap.set("n", "<leader>gD", "<cmd>FugitiveDiffTool<CR>", { desc = "Open Fugitive Diff Tool" })
vim.keymap.set("n", "<leader>gs", "<cmd>FugitiveDiffSplit<CR>", { desc = "Open Fugitive Diff Split" })
vim.keymap.set("n", "<leader>gp", "<cmd>FugitivePull<CR>", { desc = "Fugitive Pull" })
vim.keymap.set("n", "<leader>gP", "<cmd>FugitivePush<CR>", { desc = "Fugitive Push" })
vim.keymap.set("n", "<leader>ew", "<cmd>HopBegWord<CR>", { desc = "Hop Beginning Word" })
vim.keymap.set("n", "<leader>ep", "<cmd>HopPatternM<CR>", { desc = "Hop Pattern" })
vim.keymap.set("n", "<leader>ee", "<cmd>HopEndWord<CR>", { desc = "Hop End Word" })
vim.keymap.set("n", "<leader>em", "<cmd>HopMidWord<CR>", { desc = "Hop Middle Word" })
vim.keymap.set("n", "<leader>xu", "<cmd>UpdatePlugins<CR>", { desc = "Update Plugins" })
vim.keymap.set("n", "<leader>xc", "<cmd>CleanPlugins<CR>", { desc = "CleanPlugins" })
vim.keymap.set("n", "<leader>xl", "<cmd>ListPlugins<CR>", { desc = "ListPlugins" })
vim.keymap.set({ "n", "t" }, "<C-\\>", "<cmd>TermToggle<CR>", { desc = "Toggle Terminal" })
vim.keymap.set("n", "<leader>yn", "<cmd>TermCreate<CR>", { desc = "New Terminal" })
vim.keymap.set("n", "<leader>ys", "<cmd>TermChoose<CR>", { desc = "Select Terminal" })
vim.keymap.set("n", "<leader>yr", "<cmd>TermRename<CR>", { desc = "Rename Terminal" })
vim.keymap.set("n", "<leader>uu", "<cmd>UndoToggle<CR>", { desc = "Undotree Toggle" })

-- Autocmds
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
	pattern = "term://*",
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "help",
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = ".fish_profile",
	command = "setfiletype fish",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "gitcommit",
	callback = function()
		vim.cmd.startinsert()
		local buf = vim.api.nvim_get_current_buf()
		vim.keymap.set("i", "<C-c><C-c>", "<cmd>wq<CR>", { desc = "Saves And Exits Gitcommit", buf = buf })
	end,
})

vim.api.nvim_create_autocmd("BufLeave", {
	pattern = "gitcommit",
	callback = function()
		local buf = vim.api.nvim_get_current_buf()
		vim.keymap.del("i", "<C-c><C-c>", { buf = buf })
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
		vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Display All References", buffer = args.buf })
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definiton", buffer = args.buf })
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Goto Implementations", buffer = args.buf })
		vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, { desc = "Goto Type Definition", buffer = args.buf })
		vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })

		local success, comp = pcall(require, "mini.completion")
		if success then
			local cap = comp.get_lsp_capabilities()
			vim.lsp.config(vim.lsp.get_client_by_id(args.data.client_id).name, { capabilities = cap })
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

vim.api.nvim_create_autocmd("BufLeave", {
	callback = function()
		local buf = vim.api.nvim_get_current_buf()
		local name = vim.api.nvim_buf_get_name(buf)

		if vim.fn.isdirectory(name) == 1 then
			vim.schedule(function()
				if vim.api.nvim_buf_is_valid(buf) then
					vim.cmd.BufremoveDelete(buf, true)
				end
			end)
		end
	end,
})
