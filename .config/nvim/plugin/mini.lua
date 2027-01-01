-- Mini.Icons

local icons_loaded = false
vim.api.nvim_create_user_command("IconsLoad", function()
	if icons_loaded then
		return
	end
	icons_loaded = true
	require("mini.icons").setup()
end, {})

vim.api.nvim_create_user_command("IconsTweakLsp", function()
	vim.cmd.IconsLoad()
	require("mini.icons").tweak_lsp_kind()
end, {})

-- Mini.Bufremove

local bufremove_loaded = false
vim.api.nvim_create_user_command("BufremoveLoad", function()
	if bufremove_loaded then
		return
	end
	bufremove_loaded = true
	require("mini.bufremove").setup()
end, {})

local function tab_only_shows(tab, buf)
	return vim.iter(vim.api.nvim_tabpage_list_wins(tab))
		:filter(function(win)
			return vim.api.nvim_win_get_config(win).relative == ""
		end)
		:all(function(win)
			return vim.api.nvim_win_get_buf(win) == buf
		end)
end

local function close_tabs_showing(buf)
	for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
		if #vim.api.nvim_list_tabpages() == 1 then
			break
		end
		if tab_only_shows(tab, buf) then
			vim.cmd.tabclose(vim.api.nvim_tabpage_get_number(tab))
		end
	end
end

local function load_bufremove_run_func(name, func, opts)
	vim.api.nvim_create_user_command(name, function(cmd)
		vim.cmd.BufremoveLoad()
		local buf = (tonumber(cmd.args) or vim.api.nvim_get_current_buf())
		close_tabs_showing(buf)
		if vim.api.nvim_buf_is_valid(buf) then
			require("mini.bufremove")[func](buf, vim.bo[buf].filetype == "terminal")
		end
	end, opts)
end

load_bufremove_run_func("BufremoveDelete", "delete", { nargs = "?" })
load_bufremove_run_func("BufremoveWipeout", "wipeout", { nargs = "?" })
vim.api.nvim_create_user_command("BufremoveHide", function()
	vim.cmd.BufremoveLoad()
	if #vim.api.nvim_list_tabpages() > 1 and tab_only_shows(0, vim.api.nvim_get_current_buf()) then
		vim.cmd.tabclose()
	else
		require("mini.bufremove").unshow_in_window()
	end
end, {})

vim.keymap.set("n", "<leader>bd", "<cmd>BufremoveDelete<CR>", { desc = "Delete current buffer" })
vim.keymap.set("n", "<leader>bw", "<cmd>BufremoveWipeout<CR>", { desc = "Wipeout current buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>BufremoveHide<CR>", { desc = "Hide current buffer" })

-- Mini.Cmdline

local cmdline_loaded = false
vim.api.nvim_create_user_command("CmdlineLoad", function()
	if cmdline_loaded then
		return
	end
	cmdline_loaded = true
	require("mini.cmdline").setup({ autocomplete = { enable = false } })
end, {})

vim.api.nvim_create_user_command("CmdlineOpen", function()
	vim.cmd.CmdlineLoad()
	pcall(vim.keymap.del, { "n", "x" }, ":")
	vim.api.nvim_feedkeys(":", "ni", false)
end, {})

vim.keymap.set({ "n", "x" }, ":", "<cmd>CmdlineOpen<CR>", { desc = "Open Cmdline" })

-- Mini.Files

local files_loaded = false
vim.api.nvim_create_user_command("FilesLoad", function()
	if files_loaded then
		return
	end
	files_loaded = true
	require("mini.files").setup({
		mappings = {
			close = "<esc>",
			go_in = "<CR>",
			go_in_plus = "<CR>",
			go_out = "-",
			go_out_plus = "-",
			synchronize = "<M-w>",
		},
		options = {
			permanent_delete = false,
			use_as_default_explorer = false,
		},
		windows = {
			preview = true,
			width_preview = 100,
		},
	})
	vim.cmd.IconsLoad()
end)

vim.api.nvim_create_user_command("FilesOpen", function(cmd)
	vim.cmd.FilesLoad()
	require("mini.files").open(cmd.args ~= "" and cmd.args or vim.api.nvim_buf_get_name(0))
end, { nargs = "?" })

vim.api.nvim_create_user_command("FilesCWD", function()
	vim.cmd.FilesOpen(vim.fn.getcwd())
end, {})

vim.api.nvim_create_user_command("FilesClose", function()
	if not files_loaded then
		return
	end
	require("mini.files").close()
end, {})

vim.keymap.set("n", "<leader>ff", "<cmd>FilesOpen<CR>", { desc = "Files Open" })
vim.keymap.set("n", "<leader>fc", "<cmd>FilesCWD<CR>", { desc = "Files Open CWD" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "directory",
	callback = function()
		vim.schedule(vim.cmd.FilesOpen)
	end,
})

-- Mini.Notify

local notify_loaded = false
vim.api.nvim_create_user_command("NotifyLoad", function()
	if notify_loaded then
		return
	end
	notify_loaded = true
	require("mini.notify").setup()
end, {})

vim.notify = function(...)
	vim.cmd.NotifyLoad()
	local notify = require("mini.notify").make_notify()
	notify(...)
end

-- Mini.Pairs

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	callback = function()
		local pairs = require("mini.pairs")
		pairs.setup({
			modes = { insert = true },
		})
		local open = pairs.open
		pairs.open = function(pair, neigh_pattern)
			if require("strings").in_string() then
				return vim.fn.strcharpart(pair, 0, 1)
			end
			return open(pair, neigh_pattern)
		end
	end,
})

-- Mini.Pick

local pick_loaded = false
vim.api.nvim_create_user_command("PickLoad", function()
	if pick_loaded then
		return
	end
	pick_loaded = true
	require("mini.pick").setup({
		mappings = {
			delete_left = "<M-h>",
			scroll_down = "<C-d>",
			scroll_up = "<C-u>",
		},
		options = {
			use_cache = true,
		},
	})
	vim.cmd.IconsLoad()
end, {})

local function load_pick_run_func(name, func, local_opts, opts)
	vim.api.nvim_create_user_command(name, function()
		vim.cmd.PickLoad()
		vim.cmd.FilesClose()
		require("mini.pick").builtin[func](local_opts, opts)
	end, {})
end

load_pick_run_func("PickFiles", "cli", {
	command = { "fd", "-tf", "-H" },
}, {
	source = {
		show = function(bufnr, items, query)
			require("mini.pick").default_show(bufnr, items, query, { show_icons = true })
		end,
	},
})
load_pick_run_func("PickGrep", "grep_live")
load_pick_run_func("PickHelp", "help")
load_pick_run_func("PickBuffers", "buffers", { include_current = false })
vim.keymap.set("n", "<leader>pf", "<cmd>PickFiles<CR>", { desc = "Pick Files" })
vim.keymap.set("n", "<leader>pg", "<cmd>PickGrep<CR>", { desc = "Pick Grep" })
vim.keymap.set("n", "<leader>ph", "<cmd>PickHelp<CR>", { desc = "Pick Help" })
vim.keymap.set("n", "<leader>pb", "<cmd>PickBuffers<CR>", { desc = "Pick Buffers" })

-- Mini.Extra

local extra_loaded = false
vim.api.nvim_create_user_command("ExtraLoad", function()
	if extra_loaded then
		return
	end
	extra_loaded = true
	vim.cmd.PickLoad()
	require("mini.extra").setup()
end, {})

local function load_extra_run_func(name, func, local_opts, opts)
	vim.api.nvim_create_user_command(name, function()
		vim.cmd.ExtraLoad()
		vim.cmd.FilesClose()
		require("mini.extra").pickers[func](local_opts, opts)
	end, {})
end

load_extra_run_func("PickGitBranches", "git_branches")
load_extra_run_func("PickGitCommits", "git_commits")
load_extra_run_func("PickGitFiles", "git_files")
load_extra_run_func("PickGitHunks", "git_hunks", { n_context = 1 })
load_extra_run_func("PickKeymaps", "keymaps")
load_extra_run_func("PickDocumentSymbols", "lsp", { scope = "document_symbol" })
load_extra_run_func("PickWorkspaceSymbols", "lsp", { scope = "workspace_symbol" })
load_extra_run_func("PickBufLines", "buf_lines", { scope = "current" })

vim.keymap.set("n", "<leader>gb", "<cmd>PickGitBranches<CR>", { desc = "Pick Git Branches" })
vim.keymap.set("n", "<leader>gc", "<cmd>PickGitCommits<CR>", { desc = "Pick Git Commits" })
vim.keymap.set("n", "<leader>gh", "<cmd>PickGitHunks<CR>", { desc = "Pick Git Hunks" })
vim.keymap.set("n", "<leader>pp", "<cmd>PickGitFiles<CR>", { desc = "Pick Git Files" })
vim.keymap.set("n", "<leader>pk", "<cmd>PickKeymaps<CR>", { desc = "Pick Keymaps" })
vim.keymap.set("n", "<leader>pc", "<cmd>PickBufLines<CR>", { desc = "Pick Buf Lines" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		vim.keymap.set(
			"n",
			"<leader>ps",
			"<cmd>PickDocumentSymbols<CR>",
			{ desc = "Pick Document Symbols", buffer = ev.buf }
		)
		vim.keymap.set(
			"n",
			"<leader>pw",
			"<cmd>PickWorkspaceSymbols<CR>",
			{ desc = "Pick Workspace Symbols", buffer = ev.buf }
		)
	end,
})

-- Mini.Completion

local completion_loaded = false
vim.api.nvim_create_user_command("CompletionLoad", function()
	if completion_loaded then
		return
	end
	completion_loaded = true
	vim.cmd.IconsTweakLsp()
	require("mini.completion").setup({
		delay = {
			completion = 0,
			info = 0,
			signature = 0,
		},
		lsp_completion = {
			source_func = "omnifunc",
			auto_setup = false,
		},
	})
	vim.keymap.set("i", "<CR>", function()
		local cr = require("mini.pairs").cr()
		if vim.fn.pumvisible() == 1 then
			return "<C-e>" .. cr
		end
		return cr
	end, { expr = true })
end)

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "CompletionLoad",
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		vim.bo[ev.buf].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
	end,
})

vim.api.nvim_create_autocmd("InsertCharPre", {
	callback = function()
		if vim.bo.buftype == "prompt" then
			vim.b.minicompletion_disable = vim.v.char == '"'
				or vim.v.char == "'"
				or require("strings").in_string()
				or false
		end
	end,
})

-- Mini.Bracketed

local bracketed_loaded = false
vim.api.nvim_create_user_command("BracketedLoad", function()
	if bracketed_loaded then
		return
	end
	bracketed_loaded = true
	local suffix = { suffix = "" }

	require("mini.bracketed").setup({
		buffer = suffix,
		comment = suffix,
		conflict = suffix,
		diagnostic = suffix,
		file = suffix,
		indent = suffix,
		jump = suffix,
		location = suffix,
		multicursor = suffix,
		oldfile = suffix,
		quickfix = suffix,
		treesitter = suffix,
		undo = suffix,
		window = suffix,
		yank = suffix,
	})
end)

local function load_bracketed_run_func(name, func, direction, opts)
	vim.api.nvim_create_user_command(name, function()
		vim.cmd.BracketedLoad()
		require("mini.bracketed")[func](direction, opts)
	end, {})
end

load_bracketed_run_func("BracketedQuickfixNext", "quickfix", "forward")
load_bracketed_run_func("BracketedQuickfixPrev", "quickfix", "backward")
load_bracketed_run_func("BracketedQuickfixFirst", "quickfix", "first")
load_bracketed_run_func("BracketedQuickfixLast", "quickfix", "last")
vim.keymap.set("n", "]q", "<cmd>BracketedQuickfixNext<CR>", { desc = "Next Quickfix Item" })
vim.keymap.set("n", "[q", "<cmd>BracketedQuickfixPrev<CR>", { desc = "Prev Quickfix Item" })
vim.keymap.set("n", "[Q", "<cmd>BracketedQuickfixFirst<CR>", { desc = "First Quickfix Item" })
vim.keymap.set("n", "]Q", "<cmd>BracketedQuickfixLast<CR>", { desc = "Last Quickfix Item" })
