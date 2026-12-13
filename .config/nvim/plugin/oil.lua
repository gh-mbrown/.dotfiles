require("utils.pack").add({
	{ src = _G.git_root .. "stevearc/oil.nvim" },
})

local loaded = false
vim.api.nvim_create_user_command("OilLoad", function()
	if loaded then
		return
	end
	loaded = true

	pcall(vim.api.nvim_del_augroup_by_name, "lazy_oil")
	vim.cmd.packadd("oil.nvim")

	vim.cmd.IconsLoad()
	require("oil").setup({
		default_file_explorer = true,
		delete_to_trash = true,
		watch_for_changes = true,
		keymaps = {
			["g?"] = { "actions.show_help", mode = "n" },
			["<CR>"] = "actions.select",
			["<leader>fv"] = { "actions.select", opts = { vertical = true } },
			["<leader>fs"] = { "actions.select", opts = { horizontal = true } },
			["<leader>ft"] = { "actions.select", opts = { tab = true } },
			["<leader>fp"] = "actions.preview",
			["<leader>fx"] = { "actions.close", mode = "n" },
			["<leader>fr"] = "actions.refresh",
			["-"] = { "actions.parent", mode = "n" },
			["_"] = { "actions.open_cwd", mode = "n" },
			["`"] = { "actions.cd", mode = "n" },
			["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
			["gs"] = { "actions.change_sort", mode = "n" },
			["gx"] = "actions.open_external",
			["g."] = { "actions.toggle_hidden", mode = "n" },
			["g\\"] = { "actions.toggle_trash", mode = "n" },
		},
		use_default_keymaps = false,
		view_options = {
			show_hidden = true,
		},
	})
end, {})

vim.api.nvim_create_user_command("OilOpen", function(cmd)
	local args = cmd.args ~= "" and cmd.args or nil
	local dir = (args and vim.fn.isdirectory(args) == 0) and vim.fs.dirname(args) or args
	vim.cmd.OilLoad()
	require("oil").open(dir)
end, { nargs = "?" })

vim.api.nvim_create_user_command("OilOpenCWD", function()
	vim.cmd.OilOpen(vim.fn.getcwd())
end, {})

vim.api.nvim_create_user_command("OilDeleteOpen", function()
	local bufnr = vim.api.nvim_get_current_buf()
	local name = vim.api.nvim_buf_get_name(0)
	vim.cmd.OilOpen(name)
	vim.cmd.BufremoveDelete(bufnr)
end, {})

vim.keymap.set("n", "<leader>ff", "<cmd>OilOpen<CR>", { desc = "Oil Open" })
vim.keymap.set("n", "<leader>fc", "<cmd>OilOpenCWD<CR>", { desc = "Oil Open CWD" })
vim.keymap.set("n", "<leader>fd", "<cmd>OilDeleteOpen<CR>", { desc = "Oil Delete Buffer Than Open" })

-- Oil replaces netrw, so it also has to load when a directory or oil:// buffer is opened
local group = vim.api.nvim_create_augroup("lazy_oil", {})

vim.api.nvim_create_autocmd("BufAdd", {
	group = group,
	nested = true,
	callback = function(args)
		local name = vim.api.nvim_buf_get_name(args.buf)
		if name == "" or vim.fn.isdirectory(name) == 0 then
			return
		end
		vim.cmd.OilLoad()
		-- Oil's own BufAdd handler was registered too late to see this event
		vim.api.nvim_exec_autocmds("BufAdd", { group = "Oil", buffer = args.buf })
	end,
})

vim.api.nvim_create_autocmd("BufReadCmd", {
	group = group,
	pattern = { "oil://*", "oil-ssh://*", "oil-trash://*" },
	nested = true,
	callback = function(args)
		vim.cmd.OilLoad()
		require("oil").load_oil_buffer(args.buf)
	end,
})

-- Placeholder, replaced by the real command when oil loads
vim.api.nvim_create_user_command("Oil", function(cmd)
	vim.cmd.OilLoad()
	vim.cmd.Oil({ args = cmd.fargs, mods = cmd.smods, range = cmd.count > 0 and { cmd.count } or nil })
end, { nargs = "*", complete = "dir", count = true })

-- `nvim <dir>`: load now so the directory buffer is taken over during startup
for _, arg in ipairs(vim.fn.argv()) do
	if arg:find("^oil") or vim.fn.isdirectory(arg) == 1 then
		vim.cmd.OilLoad()
		break
	end
end
