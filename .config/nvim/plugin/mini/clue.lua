vim.pack.add({
	{ src = _G.mini_root .. "mini.clue" },
}, {
	confirm = false,
	load = function() end,
})

local triggers = {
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
}

local filetypes = {
	"minifiles",
	"undotree",
	"query",
}

-- Lazy load: buffer-local <nowait> stubs on each trigger key fire instantly (no 'timeoutlen'
-- wait, even with longer maps like LSP `gd`), load clue, then replay the key into its triggers.
local stub_group = vim.api.nvim_create_augroup("lazy_mini_clue", {})
local stubbed = {} -- { buf, mode, lhs }

local function remove_stubs()
	vim.api.nvim_del_augroup_by_id(stub_group)
	for _, s in ipairs(stubbed) do
		pcall(vim.keymap.del, s.mode, s.lhs, { buffer = s.buf })
	end
	stubbed = {}
end

local loaded = false
vim.api.nvim_create_user_command("ClueLoad", function()
	if loaded then
		return
	end
	loaded = true
	-- Remove stubs first: clue's triggers must be newly created maps (redefining a map keeps
	-- its old position, and <nowait> only beats buffer maps defined before it)
	remove_stubs()

	vim.cmd.packadd("mini.clue")

	local clue = require("mini.clue")
	clue.setup({
		triggers = triggers,
		clues = {
			{ mode = "n", keys = "<leader>b", desc = "+Buffers" },
			{ mode = "n", keys = "<leader>c", desc = "+Code" },
			{ mode = "n", keys = "<leader>e", desc = "+Hop" },
			{ mode = "n", keys = "<leader>f", desc = "+Files" },
			{ mode = "n", keys = "<leader>g", desc = "+Git" },
			{ mode = "n", keys = "<leader>i", desc = "+Inspect" },
			{ mode = "n", keys = "<leader>n", desc = "+Notify" },
			{ mode = "n", keys = "<leader>p", desc = "+Pick" },
			{ mode = "n", keys = "<leader>r", desc = "+Reload" },
			{ mode = "n", keys = "<leader>t", desc = "+Treesitter" },
			{ mode = "n", keys = "<leader>u", desc = "+Undotree" },
			{ mode = "n", keys = "<leader>w", desc = "+Windows" },
			{ mode = "n", keys = "<leader>x", desc = "+Plugins" },
			clue.gen_clues.square_brackets(),
			clue.gen_clues.builtin_completion(),
			clue.gen_clues.g(),
			clue.gen_clues.marks(),
			clue.gen_clues.registers(),
			clue.gen_clues.windows(),
			clue.gen_clues.z(),
		},
		window = {
			delay = 0,
		},
	})

	-- mini.files buffers are unlisted, so clue skips them by default
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf) and vim.tbl_contains(filetypes, vim.bo[buf].filetype, {}) then
			clue.ensure_buf_triggers(buf)
		end
	end
	vim.api.nvim_create_autocmd("FileType", {
		pattern = "minifiles,undotree,query",
		callback = function(ev)
			vim.schedule(function()
				if vim.api.nvim_buf_is_valid(ev.buf) then
					clue.ensure_buf_triggers(ev.buf)
				end
			end)
		end,
	})
end, {})

local function activate(keys)
	vim.cmd.ClueLoad()
	vim.api.nvim_feedkeys(vim.keycode(keys), "mi", false)
end

local function stub_buf(buf, force)
	if not vim.api.nvim_buf_is_valid(buf) or (vim.b[buf].clue_stubbed and not force) then
		return
	end
	vim.b[buf].clue_stubbed = true
	for _, t in ipairs(triggers) do
		local modes = type(t.mode) == "table" and t.mode or { t.mode }
		for _, mode in ipairs(modes) do
			-- Don't clobber an existing buffer-local map (e.g. mini.files' `'`)
			local existing = vim.api.nvim_buf_call(buf, function()
				return vim.fn.maparg(t.keys, mode, false, true)
			end)
			local is_stub = existing.desc == "Load mini.clue"
			if existing.buffer ~= 1 or is_stub then
				-- Delete before re-creating so the stub becomes the newest map (see ClueLoad)
				if is_stub then
					vim.keymap.del(mode, t.keys, { buffer = buf })
				end
				vim.keymap.set(mode, t.keys, function()
					activate(t.keys)
				end, { buffer = buf, nowait = true, desc = "Load mini.clue" })
				table.insert(stubbed, { buf = buf, mode = mode, lhs = t.keys })
			end
		end
	end
end

stub_buf(vim.api.nvim_get_current_buf())
vim.api.nvim_create_autocmd("BufEnter", {
	group = stub_group,
	callback = function(ev)
		stub_buf(ev.buf)
	end,
})
-- <nowait> only beats buffer maps defined before it, so re-create stubs after LSP maps (e.g. `gd`)
vim.api.nvim_create_autocmd("LspAttach", {
	group = stub_group,
	callback = function(ev)
		vim.schedule(function()
			if not loaded then
				stub_buf(ev.buf, true)
			end
		end)
	end,
})
