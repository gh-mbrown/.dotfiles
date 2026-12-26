local loaded = false
vim.api.nvim_create_user_command("NotifyLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("nvim-notify")

	require("notify").setup({
		render = "wrapped-compact",
		stages = "static",
		timeout = 4000,
	})
end, {})

vim.notify = function(...)
	vim.cmd.NotifyLoad()
	require("notify").notify(...)
end
