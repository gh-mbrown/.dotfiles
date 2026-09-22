local function update_plugins()
	for _, v in ipairs(vim.pack.get()) do
		if v.active then
			vim.pack.update({ v.spec.name })
		end
	end
end

local function clean_plugins()
	for _, v in ipairs(vim.pack.get()) do
		if not v.active then
			vim.pack.del({ v.spec.name })
		end
	end
end

local function list_plugins()
	local plugins = {}
	for _, v in ipairs(vim.pack.get()) do
		if v.active then
			local str = string.gsub(v.spec.src, _G.git_root, "")
			table.insert(plugins, str)
		end
	end
	table.sort(plugins)
	List_to_buffer(plugins)
end

vim.api.nvim_create_user_command("UpdatePlugins", update_plugins, {})
vim.api.nvim_create_user_command("CleanPlugins", clean_plugins, {})
vim.api.nvim_create_user_command("ListPlugins", list_plugins, {})

vim.keymap.set("n", "<leader>xu", "<cmd>UpdatePlugins<CR>", { desc = "Update Plugins" })
vim.keymap.set("n", "<leader>xc", "<cmd>CleanPlugins<CR>", { desc = "CleanPlugins" })
vim.keymap.set("n", "<leader>xl", "<cmd>ListPlugins<CR>", { desc = "ListPlugins" })
