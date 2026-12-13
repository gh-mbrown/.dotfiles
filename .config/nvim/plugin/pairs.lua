require("utils.pack").add({
	{ src = _G.git_root .. "windwp/nvim-autopairs" },
})

local loaded = false
vim.api.nvim_create_user_command("PairsLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("nvim-autopairs")
	require("nvim-autopairs").setup()
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "PairsLoad",
})
