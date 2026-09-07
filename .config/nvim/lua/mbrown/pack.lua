local function update_plugins()
	vim.iter(vim.pack.get())
		:map(function(p)
			if p.active then
				return { p.spec.name }
			end
		end)
		:each(vim.pack.update)
end

local function clean_plugins()
	vim.iter(vim.pack.get())
		:map(function(p)
			if not p.active then
				return { p.spec.name }
			end
		end)
		:each(vim.pack.del)
end

local function list_plugins()
	local plugins = vim.iter(vim.pack.get())
		:map(function(p)
			if p.active then
				local s = string.gsub(p.spec.src, git_root, "")
				return s
			end
		end)
		:totable()
	table.sort(plugins)
	require("utils").buffer.list_to_buffer(plugins)
end

vim.api.nvim_create_user_command("UpdatePlugins", update_plugins, {})
vim.api.nvim_create_user_command("CleanPlugins", clean_plugins, {})
vim.api.nvim_create_user_command("ListPlugins", list_plugins, {})
