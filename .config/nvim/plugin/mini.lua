local mini_root = _G.git_root .. "nvim-mini/"

vim.pack.add({
	{ src = mini_root .. "mini.notify" },
	{ src = mini_root .. "mini.statusline" },
}, {
	confirm = false,
})
vim.pack.add({
	{ src = mini_root .. "mini.pairs" },
	{ src = mini_root .. "mini.completion" },
	{ src = mini_root .. "mini.snippets" },
	{ src = mini_root .. "mini.pick" },
	{ src = mini_root .. "mini.extra" },
	{ src = mini_root .. "mini.cmdline" },
	{ src = mini_root .. "mini.clue" },
	{ src = mini_root .. "mini.bufremove" },
	{ src = mini_root .. "mini.files" },
	{ src = mini_root .. "mini.starter" },
	{ src = mini_root .. "mini.icons" },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
}, {
	confirm = false,
	load = function() end,
})

-- Notify load
local notify = require("mini.notify")
notify.setup({
	lsp_progress = {
		enable = true,
	},
	window = {
		config = function()
			local has_statusline = vim.o.laststatus > 0
			local pad = vim.o.cmdheight + (has_statusline and 1 or 0)
			return {
				anchor = "SE",
				col = vim.o.columns,
				row = vim.o.lines - pad,
			}
		end,
	},
})
vim.keymap.set("n", "<leader>nh", notify.show_history, { desc = "Notify History" })

-- Statusline Load
local sl = require("mini.statusline")
sl.setup({
	content = {
		active = function()
			local mode, mode_hl = sl.section_mode({})
			local diagnostics = sl.section_diagnostics({ signs = { ERROR = "!", WARN = "?", INFO = "@", HINT = "*" } })
			local filename = sl.section_filename({})
			local loc = sl.section_location({})
			local search = sl.section_searchcount({})
			return sl.combine_groups({
				{ hl = mode_hl, strings = { mode } },
				{ hl = "MiniStatuslineDevinfo", strings = { diagnostics } },
				"%<",
				{ hl = "MiniStatuslineFilename", strings = { filename } },
				"%=",
				{ hl = mode_hl, strings = { search, loc } },
			})
		end,
	},
})

-- Icons load
local icons_loaded = false
local function load_icons()
	if icons_loaded then
		return
	end
	icons_loaded = true
	vim.cmd.packadd("mini.icons")
	require("mini.icons").setup()
end

-- Files load
local files_loaded = false
local function load_files()
	if files_loaded then
		return
	end
	files_loaded = true

	load_icons()
	vim.cmd.packadd("mini.files")
	require("mini.files").setup({
		mappings = {
			go_out = "-",
			go_out_plus = "-",
			go_in = "<CR>",
			go_in_plus = "<CR>",
			close = "<esc>",
		},
		options = {
			use_as_default_explorer = false,
			permanent_delete = false,
		},
		windows = {
			preview = true,
			width_preview = 100,
		},
	})
end
vim.keymap.set("n", "<leader>fo", function()
	load_files()
	local files = require("mini.files")
	if files.close() == nil then
		local buf = vim.api.nvim_get_current_buf()
		if vim.bo[buf].filetype == "ministarter" then
			files.open(nil, false)
		else
			files.open(vim.api.nvim_buf_get_name(0))
		end
	end
end, { desc = "Open File Explorer Current File" })
vim.keymap.set("n", "<leader>fp", function()
	load_files()
	local files = require("mini.files")
	if files.close() == nil then
		files.open(nil, false)
	end
end, { desc = "Open File Explorer PWD" })

vim.api.nvim_create_user_command("CloseFileExplorer", function()
	load_files()
	local files = require("mini.files")
	if files.get_explorer_state() then
		files.close()
	end
end, {})

-- Cmdline load
local cmd_load = false
vim.keymap.set({ "n", "x" }, ":", function()
	if not cmd_load then
		cmd_load = true
		vim.cmd.packadd("mini.cmdline")
		require("mini.cmdline").setup()
	end
	vim.api.nvim_feedkeys(":", "n", false)
end)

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

vim.api.nvim_create_user_command("DeleteBuffer", function(opts)
	local args = vim.tbl_filter(function(x)
		return x ~= ""
	end, vim.split(opts.args, "%s+"))
	local buf
	local force

	if #args == 0 then
		buf = vim.api.nvim_get_current_buf()
		force = vim.bo[buf].filetype == "terminal"
	elseif #args == 1 then
		buf = tonumber(args[1])
		force = vim.bo[buf].filetype == "terminal"
	elseif #args == 2 then
		buf = tonumber(args[1])
		force = args[2] == "true"
	else
		vim.notify("Too many args", vim.log.levels.ERROR)
		return
	end

	load_buf()
	require("mini.bufremove").delete(buf, force)
end, { nargs = "*" })

vim.api.nvim_create_user_command("HideBuffer", function()
	load_buf()
	require("mini.bufremove").unshow_in_window(vim.api.nvim_get_current_win())
end, {})

vim.keymap.set("n", "<leader>bd", "<cmd>DeleteBuffer<CR>", { desc = "Delete Buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>HideBuffer<CR>", { desc = "Hide Buffer" })
vim.keymap.set("t", "<C-x>", "<cmd>DeleteBuffer<CR>", { desc = "Delete Buffer" })

-- Pairs Load
vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	callback = function()
		vim.cmd.packadd("mini.pairs")
		require("mini.pairs").setup()
	end,
})

vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
	once = true,
	callback = function()
		-- Snippets load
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

		-- Completion load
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

local pick_loaded = false
local function load_pick()
	if pick_loaded then
		return
	end
	pick_loaded = true

	load_icons()
	vim.cmd.packadd("mini.pick")
	vim.cmd.packadd("mini.extra")

	local pick = require("mini.pick")
	pick.setup({
		mappings = {
			scroll_down = "<C-d>",
			scroll_up = "<C-u>",
			delete_left = "<C-z>",
		},
		window = {
			config = default_pick,
		},
	})
	require("mini.extra").setup()
end

vim.api.nvim_create_user_command("PickFiles", function()
	load_pick()
	require("mini.pick").builtin.cli({
		command = { "fd", "-tf", "-H", "-E", "**/.git" },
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
end, {})

vim.api.nvim_create_user_command("PickProject", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.extra").pickers.git_files({})
end, {})

vim.api.nvim_create_user_command("LiveGrep", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.pick").builtin.grep_live({
		tool = "rg",
	})
end, {})

vim.api.nvim_create_user_command("PickHelp", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.pick").builtin.help({})
end, {})

vim.keymap.set("n", "<leader>ff", "<cmd>PickFiles<CR>", { desc = "Find Files" })
vim.keymap.set("n", "<leader>/", "<cmd>LiveGrep<CR>", { desc = "Live Grep" })
vim.keymap.set("n", "<leader>ph", "<cmd>PickHelp<CR>", { desc = "Pick Help" })
vim.keymap.set("n", "<leader>pb", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.pick").builtin.buffers({
		include_current = false,
	})
end, {
	desc = "Pick Buffers",
})
vim.keymap.set("n", "<leader>pd", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.extra").pickers.diagnostic({})
end, {
	desc = "Pick Diagnostics",
})
vim.keymap.set("n", "<leader>pg", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.extra").pickers.git_branches({})
end, {
	desc = "Pick Git Branches",
})
vim.keymap.set("n", "<leader>pf", "<cmd>PickProject<CR>", { desc = "Pick Project Files" })
vim.keymap.set("n", "<leader>?", function()
	load_pick()
	require("mini.extra").pickers.keymaps({})
	vim.cmd.CloseFileExplorer()
end, {
	desc = "Pick Keymaps",
})
vim.keymap.set("n", "<leader>ps", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.extra").pickers.lsp({
		scope = "document_symbol",
	})
end, {
	desc = "Pick Document Symobls",
})
vim.keymap.set("n", "<leader>pS", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.extra").pickers.lsp({
		scope = "workspace_symbol_live",
	})
end, {
	desc = "Pick Workspace Symbolds Live",
})
vim.keymap.set("n", "gr", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.extra").pickers.lsp({
		scope = "references",
	})
end, {
	desc = "Pick References",
})
vim.keymap.set("n", "<leader>pt", function()
	load_pick()
	vim.cmd.CloseFileExplorer()
	require("mini.extra").pickers.treesitter({})
end, {
	desc = "Pick Treesitter",
})

-- Clue load
vim.schedule(function()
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
			{ mode = "n", keys = "<leader>o", desc = "+Oil" },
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
end)

-- Starter load
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		local buf = vim.api.nvim_get_current_buf()
		local name = vim.api.nvim_buf_get_name(buf)

		local delete = function()
			if vim.api.nvim_buf_is_valid(buf) then
				vim.cmd.DeleteBuffer(buf, true)
			end
		end

		local get_harpoon = function()
			vim.cmd.LoadHarpoon()
			local harpoon = require("harpoon")
			local items = {}
			for _, x in ipairs(harpoon:list().items) do
				table.insert(items, {
					action = function()
						vim.cmd.edit(x.value)
						vim.api.nvim_win_set_cursor(0, { x.context.row, x.context.col })
					end,
					name = vim.fs.basename(x.value) .. " (" .. x.value .. ")",
					section = "Harpoon",
				})
			end

			return items
		end

		local pickers = {
			{
				action = vim.cmd.PickProject,
				name = "Git Files",
				section = "Pick",
			},
			{
				action = vim.cmd.PickFiles,
				name = "Find Files",
				section = "Pick",
			},
			{
				action = vim.cmd.LiveGrep,
				name = "Live Grep",
				section = "Pick",
			},
			{
				action = vim.cmd.PickHelp,
				name = "Help Tags",
				section = "Pick",
			},
		}

		if name == "" or vim.fn.isdirectory(name) == 1 then
			vim.cmd.packadd("mini.starter")
			local starter = require("mini.starter")

			local harpoon_files = get_harpoon()
			local recent_files = starter.sections.recent_files(#harpoon_files + 3, name ~= "", true)()
			for _, x in ipairs(harpoon_files) do
				recent_files = vim.tbl_filter(function(y)
					return y.name ~= x.name
				end, recent_files)
			end

			starter.setup({
				evaluate_single = true,
				items = {
					harpoon_files,
					recent_files,
					pickers,
					starter.sections.builtin_actions(),
				},
				content_hooks = {
					starter.gen_hook.indexing("all", { "Builtin actions", "Pick" }),
					starter.gen_hook.aligning("center", "center"),
				},
			})
			vim.schedule(delete)
			starter.open()
		end
	end,
})
