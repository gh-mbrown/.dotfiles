local loaded = false
local notify

local ignored_lsps = {
	fsautocomplete = true,
	zls = true,
}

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

	vim.schedule(function()
		local handler = vim.lsp.handlers["$/progress"]
		vim.lsp.handlers["$/progress"] = function(err, result, ctx, config)
			local client = vim.lsp.get_client_by_id(ctx.client_id)
			if client and ignored_lsps[client.name] then
				return
			end
			return handler(err, result, ctx, config)
		end
	end)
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
