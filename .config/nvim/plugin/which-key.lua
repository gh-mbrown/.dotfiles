require("utils.pack").add({
	{ src = _G.git_root .. "folke/which-key.nvim" },
})

-- Keys (per mode) that which-key would pop up for. Until one is pressed they are only stubs,
-- which load which-key and then hand the key over to it.
local triggers = {
	n = { "<Space>", "g", "z", "[", "]", "<C-w>", '"', "'", "`" },
	x = { "<Space>", "g", "z", "[", "]", "<C-w>", '"' },
	i = { "<C-r>" },
	c = { "<C-r>" },
}

local group = vim.api.nvim_create_augroup("lazy_which_key", {})
local stubbed = {} ---@type table<integer, boolean>

local function remove_stubs()
	for buf in pairs(stubbed) do
		if vim.api.nvim_buf_is_valid(buf) then
			for _, mode in ipairs(vim.tbl_keys(triggers)) do
				for _, map in ipairs(vim.api.nvim_buf_get_keymap(buf, mode)) do
					if map.desc == "which-key-trigger lazy" then
						pcall(vim.keymap.del, mode, map.lhs, { buffer = buf })
					end
				end
			end
		end
	end
	stubbed = {}
end

local function load()
	vim.api.nvim_clear_autocmds({ group = group })
	remove_stubs()

	vim.cmd.packadd("which-key.nvim")
	local wk = require("which-key")
	wk.setup({
		preset = "classic",
		delay = 0,
	})
	wk.add({
		{ "<leader>b", group = "Buffers" },
		{ "<leader>c", group = "Code" },
		{ "<leader>e", group = "Hop" },
		{ "<leader>f", group = "Oil" },
		{ "<leader>g", group = "Fugitive" },
		{ "<leader>i", group = "Inspect" },
		{ "<leader>n", group = "Notify" },
		{ "<leader>p", group = "Telescope" },
		{ "<leader>r", group = "Reload" },
		{ "<leader>t", group = "Treesitter" },
		{ "<leader>u", group = "Undotree" },
		{ "<leader>w", group = "Windows" },
		{ "<leader>x", group = "Plugins" },
	})

	-- which-key finishes its setup on the next event loop tick, wait so this key press isn't lost
	vim.wait(1000, function()
		return require("which-key.config").loaded
	end, 1)
end

local function in_macro()
	return vim.fn.reg_recording() ~= "" or vim.fn.reg_executing() ~= ""
end

-- Stubs are buffer-local because `nowait` only beats longer global mappings that way
local function add_stubs(buf)
	if stubbed[buf] or not vim.api.nvim_buf_is_valid(buf) then
		return
	end
	stubbed[buf] = true
	for mode, keys in pairs(triggers) do
		local taken = {}
		for _, map in ipairs(vim.api.nvim_buf_get_keymap(buf, mode)) do
			taken[map.lhs] = true
		end
		for _, key in ipairs(keys) do
			if not taken[key] then
				vim.keymap.set(mode, key, function()
					if in_macro() then
						-- Same as which-key: stay out of the way of macros
						remove_stubs()
						vim.schedule(function()
							add_stubs(vim.api.nvim_get_current_buf())
						end)
					else
						load()
						if require("which-key.state").start({ keys = key }) then
							return
						end
					end
					vim.api.nvim_feedkeys(vim.keycode(key), "mi", false)
				end, { buffer = buf, nowait = true, desc = "which-key-trigger lazy" })
			end
		end
	end
end

require("utils.pack").after_draw(function()
	add_stubs(vim.api.nvim_get_current_buf())

	vim.api.nvim_create_autocmd("BufEnter", {
		group = group,
		callback = function(args)
			add_stubs(args.buf)
		end,
	})

	-- Recording would capture the stub's fed keys twice
	vim.api.nvim_create_autocmd("RecordingEnter", { group = group, callback = remove_stubs })
	vim.api.nvim_create_autocmd("RecordingLeave", {
		group = group,
		callback = function(args)
			vim.schedule(function()
				if not package.loaded["which-key"] then
					add_stubs(args.buf)
				end
			end)
		end,
	})

	-- which-key also pops up for operators (d, y, c, ...) and visual mode
	vim.api.nvim_create_autocmd("ModeChanged", {
		group = group,
		pattern = { "n:no*", "n:[vV\22]*" },
		callback = function(args)
			if in_macro() or vim.fn.getcharstr(1) ~= "" then
				return
			end
			load()
			vim.api.nvim_exec_autocmds("ModeChanged", { group = "wk", pattern = args.match })
		end,
	})
end)
