vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.pairs" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("PairsLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.pairs")
	require("mini.pairs").setup()
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "PairsLoad",
})
