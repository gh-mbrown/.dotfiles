vim.pack.add({
	{ src = _G.git_root .. "rcarriga/nvim-notify" },
}, {
	confirm = false,
	load = function() end,
})

local notify = nil

vim.api.nvim_create_user_command("NotifyLoad", function()
	if notify then
		return
	end

	vim.cmd.packadd("nvim-notify")
	notify = require("notify")
	notify.setup({
		background_color = vim.api.nvim_get_hl(0, { name = "Float" }).bg,
		render = "wrapped-compact",
		stages = "static",
	})
end, {})

vim.api.nvim_create_user_command("TelescopeNotify", function()
	vim.cmd.NotifyLoad()

	local success, telescope, themes

	success = pcall(vim.cmd.TelescopeLoad)
	if not success then
		vim.notify("Telescope is not setup", vim.log.levels.ERROR)
		return
	end

	success, telescope = pcall(require, "telescope")

	if not success then
		vim.notify("Telescope is not installed", vim.log.levels.ERROR)
		return
	end

	success, themes = pcall(require, "telescope.themes")

	if not success then
		vim.notify("Telescope themes is not installed", vim.log.levels.ERROR)
		return
	end

	telescope.extensions.notify.notify(themes.get_ivy())
end, {})

vim.notify = function(msg, level, opts)
	vim.cmd.NotifyLoad()
	if notify then
		notify(msg, level, opts)
	else
		vim.print("Something went wrong with notify")
	end
end

vim.keymap.set("n", "<leader>pn", "<cmd>TelescopeNotify<CR>", { desc = "Telescope notify" })
