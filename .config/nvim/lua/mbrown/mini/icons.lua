local loaded = false
vim.api.nvim_create_user_command("IconsLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.icons")
	require("mini.icons").setup()
end, {})

vim.api.nvim_create_user_command("IconsLsp", function()
	vim.cmd.IconsLoad()
	require("mini.icons").tweak_lsp_kind()
end, {})
