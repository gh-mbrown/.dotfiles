require("utils.pack").add({
	{ src = _G.mini_root .. "mini.notify" },
})

local loaded = false
local notify

vim.api.nvim_create_user_command("NotifyLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.notify")

	local mini_notify = require("mini.notify")
	mini_notify.setup({
		lsp_progress = {
			enabled = true,
		},
	})
	notify = mini_notify.make_notify()
end, {})

vim.api.nvim_create_user_command("NotifyHistory", function()
	vim.cmd.NotifyLoad()
	require("mini.notify").show_history()
end, {})

vim.notify = function(...)
	vim.cmd.NotifyLoad()
	notify(...)
end

vim.keymap.set("n", "<leader>nh", "<cmd>NotifyHistory<CR>", { desc = "Notify History" })
