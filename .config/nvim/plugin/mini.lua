local mini_root = _G.git_root .. "nvim-mini/"

vim.pack.add({
	{ src = mini_root .. "mini.pairs" },
	{ src = mini_root .. "mini.indentscope" },
	{ src = mini_root .. "mini.notify" },
	{ src = mini_root .. "mini.files" },
	{ src = mini_root .. "mini.icons" },
	{ src = mini_root .. "mini.completion" },
	{ src = mini_root .. "mini.snippets" },
	{ src = mini_root .. "mini.pick" },
	{ src = mini_root .. "mini.extra" },
	{ src = mini_root .. "mini.cmdline" },
	{ src = mini_root .. "mini.clue" },
	{ src = mini_root .. "mini.bufremove" },
	{ src = mini_root .. "mini.visits" },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
}, {
	confirm = false,
	load = function() end,
})

-- Icons load
vim.cmd.packadd("mini.icons")
require("mini.icons").setup()

-- Notify load
vim.cmd.packadd("mini.notify")
local notify = require("mini.notify")
notify.setup()
vim.keymap.set("n", "<leader>nh", notify.show_history, { desc = "Notify History" })

-- Files load
vim.cmd.packadd("mini.files")
local files = require("mini.files")
files.setup({
	mappings = {
		go_in = "<CR>",
		go_in_plus = "<CR>",
		go_out = "-",
		go_out_plus = "-",
		close = "<Esc>",
	},
	options = {
		use_as_default_explorer = true,
	},
	windows = {
		preview = true,
		width_preview = 100,
	},
})
vim.keymap.set("n", "<leader>fo", function()
	files.open(vim.api.nvim_buf_get_name(0))
end, { desc = "Open File Explorer" })
vim.keymap.set("n", "<leader>fc", files.open, { desc = "Open File Explorer CWD" })

-- Cmdline load
vim.cmd.packadd("mini.cmdline")
require("mini.cmdline").setup()

-- Vists load
vim.cmd.packadd("mini.visits")
local visits = require("mini.visits")
visits.setup()

vim.keymap.set("n", "<leader>va", visits.add_label, { desc = "Add File As Label" })
vim.keymap.set("n", "<leader>vr", visits.remove_label, { desc = "Remove File As Label" })
vim.keymap.set("n", "<leader>vR", visits.remove_path, { desc = "Remove File From Paths" })

-- Bufremove load
local buf_loaded = false
local function load_buf()
	if buf_loaded then
		return
	end
	buf_loaded = true

	vim.cmd.packadd("mini.bufremove")
	require("mini.bufremove").setup()
end

local function delete_buf()
	load_buf()
	local buf = vim.api.nvim_get_current_buf()
	require("mini.bufremove").delete(buf, vim.bo[buf].filetype == "terminal")
end

local function hide_buf()
	load_buf()
	require("mini.bufremove").unshow_in_window(vim.api.nvim_get_current_win())
end

vim.keymap.set("n", "<leader>bd", delete_buf, { desc = "Delete Buffer" })
vim.keymap.set("n", "<leader>bp", hide_buf, { desc = "Hide Buffer" })
vim.keymap.set("t", "<C-x>", delete_buf, { desc = "Delete Buffer Terminal" })
vim.keymap.set("t", "<C-b>", hide_buf, { desc = "Hide Buffer Terminal" })

vim.api.nvim_create_autocmd("BufLeave", {
	callback = function()
		local buf = vim.api.nvim_get_current_buf()
		local name = vim.api.nvim_buf_get_name(buf)

		if name ~= "" and vim.fn.isdirectory(name) == 1 then
			vim.schedule(function()
				if vim.api.nvim_buf_is_valid(buf) then
					load_buf()
					require("mini.bufremove").delete(buf, true)
				end
			end)
		end
	end,
})

-- Pairs load
vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	callback = function()
		vim.cmd.packadd("mini.pairs")
		require("mini.pairs").setup()
	end,
})

-- Indent load
vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	once = true,
	callback = function()
		vim.cmd.packadd("mini.indentscope")
		require("mini.indentscope").setup({
			draw = {
				delay = 0,
			},
			symbol = "|",
		})
	end,
})

-- Completion load
vim.api.nvim_create_autocmd("BufEnter", {
	once = true,
	callback = function()
		-- Snippets
		vim.cmd.packadd("mini.snippets")
		vim.cmd.packadd("friendly-snippets")

		local snippets = require("mini.snippets")
		local gen_loader = snippets.gen_loader

		snippets.setup({
			snippets = {
				gen_loader.from_lang(),
			},
			mappings = {
				jump_next = "<Tab>",
				jump_prev = "<S-Tab>",
			},
		})

		-- Completion
		vim.cmd.packadd("mini.completion")
		require("mini.completion").setup({
			delay = {
				completion = 0,
				info = 0,
				signature = 0,
			},
		})
	end,
})

-- Pick load
local pick_loaded = false
local function load_pick()
	if pick_loaded then
		return
	end
	pick_loaded = true

	vim.cmd.packadd("mini.pick")
	vim.cmd.packadd("mini.extra")

	require("mini.pick").setup({
		mappings = {
			scroll_down = "<C-d>",
			scroll_up = "<C-u>",
			delete_left = "<C-z>",
		},
	})
	require("mini.extra").setup()
end

local function close_file_ex()
	if files.get_explorer_state() then
		files.close()
	end
end

local default_pick = function()
	local height = math.floor(0.618 * vim.o.lines)
	local width = math.floor(0.618 * vim.o.columns)
	return {
		anchor = "NW",
		height = height,
		width = width,
		row = math.floor(0.5 * (vim.o.lines - height)),
		col = math.floor(0.5 * (vim.o.columns - width)),
	}
end

local pick_opts = {
	window = {
		config = default_pick,
	},
}

vim.keymap.set("n", "<leader>ff", function()
	close_file_ex()
	load_pick()
	require("mini.pick").builtin.cli({
		command = { "fd", "-HI", "-E", "**/.git", "-tf" },
	}, {
		window = {
			config = default_pick,
		},
		source = {
			show = function(buf_id, items, query)
				return require("mini.pick").default_show(buf_id, items, query, { show_icons = true })
			end,
		},
	})
end, {
	desc = "Find Files",
})
vim.keymap.set("n", "<leader>/", function()
	close_file_ex()
	load_pick()
	require("mini.pick").builtin.grep_live({
		tool = "rg",
	}, pick_opts)
end, {
	desc = "Live Grep",
})
vim.keymap.set("n", "<leader>ph", function()
	close_file_ex()
	load_pick()
	require("mini.pick").builtin.help({}, pick_opts)
end, {
	desc = "Pick Help",
})
vim.keymap.set("n", "<leader>pb", function()
	close_file_ex()
	load_pick()
	require("mini.pick").builtin.buffers({
		include_current = false,
	}, pick_opts)
end, {
	desc = "Pick Buffers",
})
vim.keymap.set("n", "<leader>pd", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.diagnostic({}, pick_opts)
end, {
	desc = "Pick Diagnostics",
})
vim.keymap.set("n", "<leader>pg", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.git_branches({}, pick_opts)
end, {
	desc = "Pick Git Branches",
})
vim.keymap.set("n", "<leader>pf", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.git_files({}, pick_opts)
end, {
	desc = "Pick Project Files",
})
vim.keymap.set("n", "<leader>?", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.keymaps({}, pick_opts)
end, {
	desc = "Pick Keymaps",
})
vim.keymap.set("n", "<leader>ps", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.lsp({
		scope = "document_symbol",
	}, pick_opts)
end, {
	desc = "Pick Document Symobls",
})
vim.keymap.set("n", "<leader>pS", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.lsp({
		scope = "workspace_symbol_live",
	}, pick_opts)
end, {
	desc = "Pick Workspace Symbolds Live",
})
vim.keymap.set("n", "gr", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.lsp({
		scope = "references",
	}, pick_opts)
end, {
	desc = "Pick References",
})
vim.keymap.set("n", "<leader>pt", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.treesitter({}, pick_opts)
end, {
	desc = "Pick Treesitter",
})
vim.keymap.set("n", "<leader>pl", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.visit_labels({}, pick_opts)
end, { desc = "Pick Labels" })
vim.keymap.set("n", "<leader>pv", function()
	close_file_ex()
	load_pick()
	require("mini.extra").pickers.visit_paths({}, pick_opts)
end, { desc = "Pick Visits" })

-- Terminal Keys
vim.keymap.set("n", "<leader>yt", function()
	close_file_ex()
	load_pick()
	local terms = vim.iter(vim.api.nvim_list_bufs())
		:filter(function(b)
			return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.bo[b].buftype == "terminal"
		end)
		:map(vim.fn.bufname)
		:totable()

	if #terms > 1 then
		local conf = pick_opts
		conf["source"] = {
			items = terms,
			name = "Terminals",
			choose_marked = function(selection)
				if selection then
					vim.cmd.buffer(selection)
				end
			end,
		}
		require("mini.pick").start(conf)
	elseif #terms == 1 then
		vim.cmd.buffer(terms[1])
	else
		vim.cmd.terminal()
	end
end, { desc = "Toggle Terminal" })
vim.keymap.set("n", "<leader>yn", "<cmd>terminal<CR>", { desc = "New Terminal" })

vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		vim.cmd.packadd("mini.clue")
		local clue = require("mini.clue")

		clue.setup({
			triggers = {
				{ mode = { "n", "x" }, keys = "<leader>" },
				{ mode = "n", keys = "[" },
				{ mode = "n", keys = "]" },
				{ mode = "i", keys = "<C-x>" },
				{ mode = { "n", "x" }, keys = "g" },
				{ mode = { "n", "x" }, keys = "'" },
				{ mode = { "n", "x" }, keys = "`" },
				{ mode = { "n", "x" }, keys = '"' },
				{ mode = { "i", "c" }, keys = "<C-r>" },
				{ mode = "n", keys = "<C-w>" },
				{ mode = { "n", "x" }, keys = "z" },
				{ mode = { "x", "o" }, keys = "a" },
				{ mode = { "x", "o" }, keys = "i" },
			},
			clues = {
				{ mode = "n", keys = "<leader>p", desc = "+Pick" },
				{ mode = "n", keys = "<leader>b", desc = "+Buffer" },
				{ mode = "n", keys = "<leader>c", desc = "+Code" },
				{ mode = "n", keys = "<leader>e", desc = "+EasyMotion" },
				{ mode = "n", keys = "<leader>f", desc = "+Files" },
				{ mode = "n", keys = "<leader>g", desc = "+Git" },
				{ mode = "n", keys = "<leader>h", desc = "+Harpoon" },
				{ mode = "n", keys = "<leader>i", desc = "+Inspect" },
				{ mode = "n", keys = "<leader>x", desc = "+Plugins" },
				{ mode = "n", keys = "<leader>r", desc = "+Restart" },
				{ mode = "n", keys = "<leader>t", desc = "+Treesitter" },
				{ mode = "n", keys = "<leader>u", desc = "+Undotree" },
				{ mode = "n", keys = "<leader>w", desc = "+Window" },
				{ mode = "n", keys = "<leader>n", desc = "+Notify" },
				{ mode = "n", keys = "<leader>y", desc = "+Terminal" },
				clue.gen_clues.builtin_completion(),
				clue.gen_clues.g(),
				clue.gen_clues.registers(),
				clue.gen_clues.windows(),
				clue.gen_clues.square_brackets(),
				clue.gen_clues.marks(),
				clue.gen_clues.z(),
			},
			window = {
				delay = 0,
			},
		})
	end,
})
