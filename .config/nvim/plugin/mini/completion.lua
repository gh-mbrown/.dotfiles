vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.completion" },
}, {
	confirm = false,
	load = function() end,
})

local OMNIFUNC = "v:lua.MiniCompletion.completefunc_lsp"
local loaded = false

local function attach_completion(buf)
	if not loaded or not vim.api.nvim_buf_is_valid(buf) then
		return
	end

	local clients = vim.lsp.get_clients({ bufnr = buf, method = "textDocument/completion" })
	if #clients > 0 then
		vim.bo[buf].omnifunc = OMNIFUNC
	end
end

vim.api.nvim_create_user_command("CompletionLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.completion")
	require("mini.completion").setup({
		delay = {
			completion = 0,
			info = 0,
			signature = 1000,
		},
		lsp_completion = {
			source_func = "omnifunc",
			auto_setup = false,
		},
	})

	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		attach_completion(buf)
	end
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "CompletionLoad",
})

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		if vim.tbl_contains(_G.ignore_files, args.match, {}) then
			vim.b[args.buf].minicompletion_disable = true
		end
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		attach_completion(args.buf)
	end,
})
