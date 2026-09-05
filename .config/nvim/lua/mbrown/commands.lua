local function open_terminal()
	local terms = vim.iter(vim.api.nvim_list_bufs())
		:filter(function(b)
			return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.bo[b].buftype == "terminal"
		end)
		:map(vim.fn.bufname)
		:totable()

	if #terms > 1 then
		vim.ui.select(terms, {
			prompt = "Terminals",
		}, function(selection)
			vim.cmd.buffer(selection)
		end)
	elseif #terms == 1 then
		vim.cmd.buffer(terms[1])
	else
		vim.cmd.terminal()
	end
end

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

vim.api.nvim_create_user_command("OpenTerminal", open_terminal, {})
vim.api.nvim_create_user_command("UpdatePlugins", update_plugins, {})
vim.api.nvim_create_user_command("CleanPlugins", clean_plugins, {})
vim.api.nvim_create_user_command("ListPlugins", list_plugins, {})
