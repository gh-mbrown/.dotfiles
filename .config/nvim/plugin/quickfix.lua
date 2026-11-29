vim.api.nvim_create_user_command("NextItemQF", function()
	if not pcall(vim.cmd, "cnext") then
		vim.cmd("cfirst")
	end
	vim.cmd("normal! zz")
end, {})

vim.api.nvim_create_user_command("PrevItemQF", function()
	if not pcall(vim.cmd, "cprev") then
		vim.cmd("clast")
	end
	vim.cmd("normal! zz")
end, {})

vim.api.nvim_create_user_command("CloseQF", function()
	vim.cmd.cclose()
end, {})
