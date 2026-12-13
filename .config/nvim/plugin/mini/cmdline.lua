require("utils.pack").add({
	{ src = _G.mini_root .. "mini.cmdline" },
})

local loaded = false
vim.api.nvim_create_user_command("CmdlineLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.cmdline")
	require("mini.cmdline").setup()
end, {})

vim.api.nvim_create_user_command("CmdlineOpen", function()
	vim.cmd.CmdlineLoad()
	-- Only needed to trigger the load: give ':' back to Neovim
	pcall(vim.keymap.del, { "n", "x" }, ":")
	vim.api.nvim_feedkeys(":", "ni", false)
end, {})

vim.keymap.set({ "n", "x" }, ":", "<cmd>CmdlineOpen<CR>", { desc = "Open Cmdline" })
