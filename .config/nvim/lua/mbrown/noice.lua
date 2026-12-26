local loaded = false
vim.api.nvim_create_user_command("NoiceLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.NotifyLoad()
	vim.cmd.packadd("nui.nvim")
	vim.cmd.packadd("noice.nvim")

	require("noice").setup({
		routes = {
			-- Hide the "N fewer lines" message shown after deleting lines
			{
				filter = { event = "msg_show", find = "^%d+ fewer lines$" },
				opts = { skip = true },
			},
		},
		presets = {
			lsp_doc_border = true,
		},
	})

	if vim.v.vim_did_enter == 1 then
		vim.wait(200, require("noice.config").is_running, 1)
	end
end, {})

vim.api.nvim_create_autocmd("CmdlineEnter", {
	once = true,
	command = "NoiceLoad",
})
