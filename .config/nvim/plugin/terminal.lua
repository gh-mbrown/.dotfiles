vim.pack.add({
	{ src = _G.git_root .. "akinsho/toggleterm.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false

local function load_term()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("toggleterm.nvim")
	local success, nord = pcall(require, "nord.plugins.toggleterm")
	local term_opts = {
		direction = "tab",
	}
	local opts = success and nord.make_opts(term_opts) or term_opts
	require("toggleterm").setup(opts)
end

vim.keymap.set({ "n", "t" }, "<C-\\>", function()
	load_term()
	vim.cmd.ToggleTerm()
end, { desc = "Toggle Terminal" })
vim.keymap.set("n", "<leader>yn", function()
	load_term()
	vim.cmd.TermNew()
end, { desc = "New Terminal" })
vim.keymap.set("n", "<leader>ys", function()
	load_term()
	vim.cmd.TermSelect()
end, { desc = "Select Terminal" })
vim.keymap.set("n", "<leader>yr", function()
	load_term()
	vim.cmd.ToggleTermSetName()
end, { desc = "Rename Terminal" })
