vim.pack.add({
	{ src = _G.git_root .. "stevearc/oil.nvim" },
	{ src = _G.git_root .. "nvim-mini/mini.icons" },
}, {
	confirm = false,
})

require("mini.icons").setup()
local oil = require("oil")
oil.setup({
	keymaps = {
		["g?"] = { "actions.show_help", mode = "n" },
		["<CR>"] = "actions.select",
		["<C-c>"] = { "actions.close", mode = "n" },
		["-"] = { "actions.parent", mode = "n" },
		["_"] = { "actions.open_cwd", mode = "n" },
		["`"] = { "actions.cd", mode = "n" },
		["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
		["gs"] = { "actions.change_sort", mode = "n" },
		["gx"] = "actions.open_external",
		["g."] = { "actions.toggle_hidden", mode = "n" },
		["g\\"] = { "actions.toggle_trash", mode = "n" },
		["<C-p>"] = "actions.preview",
	},
	use_default_keymaps = false,
	delete_to_trash = true,
	view_options = {
		show_hidden = true,
	},
})

vim.keymap.set("n", "<leader>oo", oil.open)
vim.keymap.set("n", "<leader>of", oil.toggle_float)
vim.keymap.set("n", "<leader>oc", function()
	local buf = vim.api.nvim_get_current_buf()
	oil.open()
	vim.api.nvim_buf_delete(buf, { force = vim.bo[buf].buftype == "terminal" })
end)
