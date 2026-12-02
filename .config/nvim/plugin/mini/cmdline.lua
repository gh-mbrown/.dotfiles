vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.cmdline" },
}, {
	confirm = false,
	load = function() end,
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
	vim.api.nvim_feedkeys(":", "ni", false)
end, {})

vim.keymap.set({ "n", "x" }, ":", "<cmd>CmdlineOpen<CR>", { desc = "Open Cmdline" })
