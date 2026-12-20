---Passes buffer num to set omnifunc
---@param buf integer
local function set_omnifunc(buf)
	vim.bo[buf].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
end

local loaded = false
vim.api.nvim_create_user_command("CompletionLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.completion")
	vim.cmd.packadd("mini.snippets")
	vim.cmd.packadd("friendly-snippets")

	local snippets = require("mini.snippets")
	snippets.setup({
		snippets = {
			snippets.gen_loader.from_lang(),
		},
		mappings = {
			jump_next = "<Tab>",
			jump_prev = "<S-Tab>",
		},
	})
	snippets.start_lsp_server()

	require("mini.completion").setup({
		delay = {
			completion = 0,
			info = 0,
			signature = 0,
		},
		lsp_completion = {
			source_func = "omnifunc",
			auto_setup = false,
		},
	})

	-- Clients that attached before this module was loaded
	for _, client in ipairs(vim.lsp.get_clients()) do
		for buf in pairs(client.attached_buffers) do
			set_omnifunc(buf)
		end
	end

	vim.cmd.IconsLsp()
end, {})

vim.api.nvim_create_user_command("SnippetsStop", function()
	if not loaded then
		return
	end
	require("mini.snippets").session.stop()
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "CompletionLoad",
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		set_omnifunc(args.buf)
	end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
	command = "SnippetsStop",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = _G.ignore_files,
	callback = function(args)
		vim.b[args.buf].minicompletion_disable = true
	end,
})
