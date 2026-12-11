vim.api.nvim_create_user_command("UpdatePlugins", function()
	require("utils.pack").flush()
	for _, v in ipairs(vim.pack.get()) do
		if v.active then
			vim.pack.update({ v.spec.name })
		end
	end
end, {})

vim.api.nvim_create_user_command("CleanPlugins", function()
	require("utils.pack").flush()
	for _, v in ipairs(vim.pack.get()) do
		if not v.active then
			vim.pack.del({ v.spec.name })
		end
	end
end, {})

vim.api.nvim_create_user_command("ListPlugins", function()
	require("utils.pack").flush()
	local plugins = {}
	for _, v in ipairs(vim.pack.get()) do
		if v.active then
			local str = string.gsub(v.spec.name, _G.git_root, "")
			table.insert(plugins, str)
		end
	end
	table.sort(plugins)
	require("utils").buffers.list_to_buffer(plugins)
end, {})

vim.keymap.set("n", "<leader>xu", "<cmd>UpdatePlugins<CR>", { desc = "Update Plugins" })
vim.keymap.set("n", "<leader>xc", "<cmd>CleanPlugins<CR>", { desc = "Clean Plugins" })
vim.keymap.set("n", "<leader>xl", "<cmd>ListPlugins<CR>", { desc = "List Plugins" })

-- Register every plugin with vim.pack once the UI is up
require("utils.pack").after_draw(require("utils.pack").flush)
