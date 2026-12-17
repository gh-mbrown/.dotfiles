require("utils.pack").add({
	{ src = _G.mini_root .. "mini.bufremove" },
})

local loaded = false
vim.api.nvim_create_user_command("BufremoveLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.bufremove")
	require("mini.bufremove").setup()
end, {})

vim.api.nvim_create_user_command("BufremoveDelete", function(cmd)
	vim.cmd.BufremoveLoad()
	local buf = cmd.args ~= "" and tonumber(cmd.args) or vim.api.nvim_get_current_buf()
	require("mini.bufremove").delete(buf, vim.bo[buf].filetype == "terminal")
end, { nargs = "?" })

vim.api.nvim_create_user_command("BufremoveWipeout", function(cmd)
	vim.cmd.BufremoveLoad()
	local buf = cmd.args ~= "" and tonumber(cmd.args) or vim.api.nvim_get_current_buf()
	require("mini.bufremove").wipeout(buf, vim.bo[buf].filetype == "terminal")
end, { nargs = "?" })

vim.api.nvim_create_user_command("BufremoveHide", function()
	vim.cmd.BufremoveLoad()
	require("mini.bufremove").unshow_in_window()
end, {})

vim.keymap.set("n", "<leader>bd", "<cmd>BufremoveDelete<CR>", { desc = "Delete current buffer" })
vim.keymap.set("n", "<leader>bw", "<cmd>BufremoveWipeout<CR>", { desc = "Wipeout current buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>BufremoveHide<CR>", { desc = "Hide current buffer" })
vim.keymap.set("t", "<C-x>", "<cmd>BufremoveDelete<CR>", { desc = "Delete current buffer terminal" })

vim.api.nvim_create_autocmd("Filetype", {
	pattern = "directory",
	callback = function(ev)
		vim.bo[ev.buf].bufhidden = "wipe"
	end,
})
