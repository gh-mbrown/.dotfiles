vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.snippets" },
	{ src = _G.git_root .. "rafamadriz/friendly-snippets" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("SnippetsLoad", function()
	if loaded then
		return
	end
	loaded = true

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
end, {})

vim.api.nvim_create_user_command("SnippetsStop", function()
	if not loaded then
		return
	end

	require("mini.snippets").session.stop()
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	callback = function(args)
		if vim.tbl_contains(_G.ignore_files, args.match, {}) then
			return
		end
		vim.cmd.SnippetsLoad()
	end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
	command = "SnippetsStop",
})
