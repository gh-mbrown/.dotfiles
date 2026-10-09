vim.api.nvim_create_user_command("UpdatePlugins", function()
	for _, v in ipairs(vim.pack.get()) do
		if v.active then
			vim.pack.update({ v.spec.name })
		end
	end
end, {})

vim.api.nvim_create_user_command("CleanPlugins", function()
	for _, v in ipairs(vim.pack.get()) do
		if not v.active then
			vim.pack.del({ v.spec.name })
		end
	end
end, {})

vim.api.nvim_create_user_command("ListPlugins", function()
	local plugins = {}
	for _, v in ipairs(vim.pack.get()) do
		if v.active then
			local str = string.gsub(v.spec.src, _G.git_root, "")
			table.insert(plugins, str)
		end
	end
	table.sort(plugins)
    require("utils").buffers.list_to_buffer(plugins)
end, {})
