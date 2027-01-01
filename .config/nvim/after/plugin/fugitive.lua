vim.api.nvim_create_autocmd("FileType", {
	pattern = "gitcommit",
	callback = function(ev)
		vim.cmd.startinsert()
		vim.keymap.set("i", "<C-c><C-c>", "<cmd>wq<CR>", { desc = "Saves and Exits Gitcommit", buffer = ev.buf })
	end,
})

local function load_fugitive_run_func(name, func, args)
	vim.api.nvim_create_user_command(name, function()
		vim.cmd.FilesClose()
		func(args)
	end, {})
end

load_fugitive_run_func("FugitiveOpen", vim.cmd.Git)
load_fugitive_run_func("FugitiveBlame", vim.cmd.Git, "blame")
load_fugitive_run_func("FugitiveMergeTool", vim.cmd.Git, "mergetool")
load_fugitive_run_func("FugitiveDiffSplit", vim.cmd.Gvdiffsplit)
load_fugitive_run_func("FugitivePull", vim.cmd.Git, "pull --rebase")
load_fugitive_run_func("FugitivePush", vim.cmd.Git, "push")
load_fugitive_run_func("FugitiveHistory", vim.cmd.Git, "log -p --follow -- %")
load_fugitive_run_func("FugitiveCommits", vim.cmd.Gclog)

vim.keymap.set("n", "<leader>gg", "<cmd>FugitiveOpen<CR>", { desc = "Fugitive Open" })
vim.keymap.set("n", "<leader>gB", "<cmd>FugitiveBlame<CR>", { desc = "Fugitive Blame" })
vim.keymap.set("n", "<leader>gm", "<cmd>FugitiveMergeTool<CR>", { desc = "Fugitive Merge Tool" })
vim.keymap.set("n", "<leader>gd", "<cmd>FugitiveDiffSpit<CR>", { desc = "Fugitive Diff Split" })
vim.keymap.set("n", "<leader>gp", "<cmd>FugitivePull<CR>", { desc = "Fugitive Pull" })
vim.keymap.set("n", "<leader>gP", "<cmd>FugitivePush<CR>", { desc = "Fugitive Push" })
vim.keymap.set("n", "<leader>gl", "<cmd>FugitiveHistory<CR>", { desc = "Fugitive History" })
vim.keymap.set("n", "<leader>gc", "<cmd>FugitiveCommits<CR>", { desc = "Fugitive Commits" })

vim.api.nvim_create_autocmd("BufEnter", {
	pattern = "fugitive://*",
	callback = function(ev)
		local in_qflist = vim.iter(vim.fn.getqflist()):any(function(item)
			return item.bufnr == ev.buf
		end)
		if not in_qflist then
			return
		end

		vim.keymap.set("n", "gq", function()
			vim.cmd("cclose")
			vim.cmd.BufremoveDelete(ev.buf)
		end, { buffer = ev.buf, silent = true, desc = "Close Gclog buffer and quickfix" })
	end,
})
