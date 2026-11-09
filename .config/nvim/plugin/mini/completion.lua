vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.completion" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("CompletionLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.completion")
	require("mini.completion").setup({
		lsp_completion = {
			source_func = "omnifunc",
			auto_setup = false,
		},
	})

	for _, c in ipairs(vim.lsp.get_clients()) do
		for _, b in ipairs(vim.lsp.get_buffers_by_client_id(c.id)) do
			vim.bo[b].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
		end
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
		vim.bo[args.buf].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
	end,
})
