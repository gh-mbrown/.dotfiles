vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
	pattern = "term://*",
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
		vim.cmd.startinsert()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "help",
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})

vim.api.nvim_create_autocmd("CmdlineChanged", {
	callback = function()
		if vim.fn.wildmenumode() == 0 then
			vim.fn.wildtrigger()
		end
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = ".fish_profile",
	command = "setfiletype fish",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "qf",
	callback = function()
		vim.keymap.set("n", "<Esc>", "<cmd>cclose<CR>", { buffer = vim.api.nvim_get_current_buf() })
	end,
})
