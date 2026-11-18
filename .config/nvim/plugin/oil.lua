vim.pack.add({
	{ src = _G.git_root .. "stevearc/oil.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("OilLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("oil.nvim")
	require("oil").setup({
		default_file_explorer = false,
		columns = {
			"icon",
		},
		delete_to_trash = true,
		keymaps = {
			["g?"] = { "actions.show_help", mode = "n" },
			["<CR>"] = "actions.select",
			["<leader>ov"] = { "actions.select", opts = { vertical = true } },
			["<leader>oh"] = { "actions.select", opts = { horizontal = true } },
			["<leader>ot"] = { "actions.select", opts = { tab = true } },
			["<leader>op"] = "actions.preview",
			["<leader>oc"] = { "actions.close", mode = "n" },
			["<leader>or"] = "actions.refresh",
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
			case_insensitive = true,
		},
	})
end, {})

vim.api.nvim_create_user_command("OilOpen", function(cmd)
	local path = cmd.args ~= "" and cmd.args or nil
	vim.cmd.OilLoad()
	vim.cmd.IconsLoad()
	require("oil").open(path)
end, { nargs = "?" })

vim.api.nvim_create_user_command("OilOpenDelete", function()
	local buf = vim.api.nvim_get_current_buf()
	vim.cmd.OilOpen()
	vim.cmd.BufremoveDelete(buf)
end, {})

vim.api.nvim_create_user_command("OilOpenCWD", function()
	vim.cmd.OilOpen(vim.fn.getcwd())
end, {})

vim.api.nvim_create_user_command("OilOpenHor", function()
	vim.cmd.split()
	vim.cmd.OilOpen()
end, {})

vim.api.nvim_create_user_command("OilOpenVer", function()
	vim.cmd.vsplit()
	vim.cmd.OilOpen()
end, {})

vim.api.nvim_create_user_command("OilFloat", function(cmd)
	local path = cmd.args ~= "" and cmd.args or nil
	vim.cmd.OilLoad()
	vim.cmd.IconsLoad()
	require("oil").toggle_float(path)
end, { nargs = "?" })

vim.api.nvim_create_user_command("OilFloatCWD", function()
	vim.cmd.OilFloat(vim.fn.getcwd())
end, {})

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		vim.schedule(function()
			local path = vim.api.nvim_buf_get_name(0)

			if path ~= "" and vim.fn.isdirectory(path) == 1 then
				vim.cmd.OilOpen(path)
				vim.cmd.bwipeout(path)
			end
		end)
	end,
})

vim.keymap.set("n", "<leader>oo", "<cmd>OilOpen<CR>", { desc = "Open Oil at current file" })
vim.keymap.set("n", "<leader>oO", "<cmd>OilOpenCWD<CR>", { desc = "Open Oil at CWD" })
vim.keymap.set("n", "<leader>od", "<cmd>OilOpenDelete<CR>", { desc = "Open Oil and delete previous buffer" })
vim.keymap.set("n", "<leader>os", "<cmd>OilOpenHor<CR>", { desc = "Open Oil in horizontal split" })
vim.keymap.set("n", "<leader>oS", "<cmd>OilOpenVer<CR>", { desc = "Open Oil in vertical split" })
vim.keymap.set("n", "<M-d>", "<cmd>OilFloat<CR>", { desc = "Toggle Oil float" })
vim.keymap.set("n", "<M-p>", "<cmd>OilFloatCWD<CR>", { desc = "Toggle Oil float CWD" })
