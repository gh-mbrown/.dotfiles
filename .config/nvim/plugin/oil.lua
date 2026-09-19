vim.pack.add({
	{ src = _G.git_root .. "stevearc/oil.nvim" },
}, {
	confirm = false,
})

local oil = require("oil")
oil.setup({
	delete_to_trash = true,
	view_options = {
		show_hidden = true,
	},
	use_default_keymaps = false,
	keymaps = {
		["g?"] = { "actions.show_help", mode = "n" },
		["<CR>"] = "actions.select",
		["<C-s>"] = { "actions.select", opts = { vertical = true } },
		["<C-m>"] = { "actions.select", opts = { horizontal = true } },
		["<C-t>"] = { "actions.select", opts = { tab = true } },
		["<C-p>"] = "actions.preview",
		["<C-z>"] = "actions.refresh",
		["-"] = { "actions.parent", mode = "n" },
		["_"] = { "actions.open_cwd", mode = "n" },
		["`"] = { "actions.cd", mode = "n" },
		["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
		["gs"] = { "actions.change_sort", mode = "n" },
		["gx"] = "actions.open_external",
		["g."] = { "actions.toggle_hidden", mode = "n" },
		["g\\"] = { "actions.toggle_trash", mode = "n" },
		["<leader>oc"] = { "actions.close", mode = "n" },
	},
})

vim.keymap.set("n", "<leader>ot", oil.toggle_float, { desc = "Oil Toggle" })
vim.keymap.set("n", "<leader>oo", oil.open, { desc = "Oil Open" })
vim.keymap.set("n", "<leader>od", function()
	local buf = vim.api.nvim_get_current_buf()
	oil.open()
	vim.cmd.DeleteBuffer(buf)
end, { desc = "Delete Buffer To Oil" })
