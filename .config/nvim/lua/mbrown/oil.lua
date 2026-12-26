local loaded = false
vim.api.nvim_create_user_command("OilLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("oil.nvim")

	vim.cmd.IconsLoad()
	require("oil").setup({
		default_file_explorer = false,
		columns = {
			"icon",
		},
		delete_to_trash = true,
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
	local file = cmd.args ~= "" and cmd.args or vim.api.nvim_buf_get_name(0)
	local dirname = vim.fn.isdirectory(file) == 1 and file or vim.fs.dirname(file)
	vim.cmd.OilLoad()
	require("oil").open(dirname)
end, { nargs = "?" })

vim.api.nvim_create_user_command("OilCWD", function()
	vim.cmd.OilOpen(vim.fn.getcwd())
end, {})

vim.api.nvim_create_user_command("OilDelete", function()
	local bufnr = vim.api.nvim_get_current_buf()
	local name = vim.api.nvim_buf_get_name(bufnr)
	vim.cmd.OilOpen(name)
	vim.cmd.BufremoveDelete(bufnr)
end, {})

vim.keymap.set("n", "<leader>ff", "<cmd>OilOpen<CR>", { desc = "Opens Oil Explorer" })
vim.keymap.set("n", "<leader>fc", "<cmd>OilCWD<CR>", { desc = "Opens Oil Explorer CWD" })
vim.keymap.set("n", "<leader>fd", "<cmd>OilDelete<CR>", { desc = "Delete Previous Buffer Open Oil" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "directory",
	callback = function(ev)
		vim.schedule(function()
			vim.cmd.OilOpen(ev.file)
		end)
	end,
})
