require("utils.pack").add({
	{ src = _G.git_root .. "tpope/vim-fugitive" },
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "gitcommit",
	callback = function()
		vim.cmd.startinsert()
		local buf = vim.api.nvim_get_current_buf()
		vim.keymap.set("i", "<C-c><C-c>", "<cmd>wq<CR>", { desc = "Saves And Exits Gitcommit", buf = buf })
	end,
})

local loaded = false
vim.api.nvim_create_user_command("FugitiveLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("vim-fugitive")
end, {})

-- Placeholders so :Git / :G work before load; fugitive redefines both when it loads
for _, name in ipairs({ "Git", "G" }) do
	vim.api.nvim_create_user_command(name, function(cmd)
		vim.cmd.FugitiveLoad()
		vim.cmd(cmd.mods .. " Git" .. (cmd.bang and "!" or "") .. " " .. cmd.args)
	end, {
		nargs = "*",
		bang = true,
		complete = function(...)
			vim.cmd.FugitiveLoad()
			return vim.fn["fugitive#Complete"](...)
		end,
	})
end

vim.api.nvim_create_user_command("FugitiveOpen", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git()
end, {})

vim.api.nvim_create_user_command("FugitiveBlame", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("blame")
end, {})

vim.api.nvim_create_user_command("FugitiveMergeTool", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("mergetool")
end, {})

vim.api.nvim_create_user_command("FugitiveDiffSplit", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Gvdiffsplit()
end, {})

vim.api.nvim_create_user_command("FugitivePull", function()
	vim.cmd.FugitiveLoad()
	vim.cmd.Git("pull --rebase")
end, {})

vim.api.nvim_create_user_command("FugitivePush", function()
	vim.cmd.FugitivePull()
	vim.cmd.Git("push")
end, {})

vim.keymap.set("n", "<leader>gg", "<cmd>FugitiveOpen<CR>", { desc = "Fugitive" })
vim.keymap.set("n", "<leader>gl", "<cmd>FugitiveBlame<CR>", { desc = "Fugitive Blame" })
vim.keymap.set("n", "<leader>gm", "<cmd>FugitiveMergeTool<CR>", { desc = "Fugitive Merge Tool" })
vim.keymap.set("n", "<leader>gs", "<cmd>FugitiveDiffSplit<CR>", { desc = "Fugitive Diff Split" })
vim.keymap.set("n", "<leader>gp", "<cmd>FugitivePull<CR>", { desc = "Fugitive Pull" })
vim.keymap.set("n", "<leader>gP", "<cmd>FugitivePush<CR>", { desc = "Fugitive Push" })
