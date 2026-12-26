local loaded = false
vim.api.nvim_create_user_command("IconsLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("nvim-web-devicons")
	require("nvim-web-devicons").setup()
end, {})
