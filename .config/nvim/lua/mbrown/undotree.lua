local function load_undotree_run_func(func)
	return function()
		vim.cmd.UndotreeLoad()
		require("undotree")[func]()
	end
end
local loaded = false
vim.api.nvim_create_user_command("UndotreeLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.o.undofile = true
	vim.o.undodir = vim.fn.stdpath("data") .. "/undo"

	vim.cmd.packadd("undotree")
	require("undotree").setup({
		float_diff = true,
		layout = "left_bottom",
		position = "left",
		window = {
			width = 0.1,
			border = "bold",
		},
		keymaps = {
			["move_next"] = "j",
			["move_prev"] = "k",
			["move2parent"] = "gj",
			["move_change_next"] = "J",
			["move_change_prev"] = "K",
			["action_enter"] = "<cr>",
			["enter_diffbuf"] = "p", -- is defined for both undotree and preview buffers, so it works as a toggle
			["quit"] = "<esc>", -- is defined for both undotree and preview buffers
			["update_undotree_view"] = "S",
		},
	})
end)

vim.api.nvim_create_user_command("UndotreeToggle", load_undotree_run_func("toggle"), {})
vim.keymap.set("n", "<leader>uu", "<cmd>UndotreeToggle<CR>", { desc = "Toggle Undotree" })
