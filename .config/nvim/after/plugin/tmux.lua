local key_to_func_map = {
	h = { command = "<cmd>TmuxNavigateLeft<CR>", direction = "left" },
	j = { command = "<cmd>TmuxNavigateDown<CR>", direction = "bottom" },
	k = { command = "<cmd>TmuxNavigateUp<CR>", direction = "top" },
	l = { command = "<cmd>TmuxNavigateRight<CR>", direction = "right" },
}
for key, value in pairs(key_to_func_map) do
	local command = value.command
	local direction = value.direction
	vim.keymap.del({ "n", "t" }, "<C-" .. key .. ">")
	vim.keymap.set({ "n", "t" }, "<M-" .. key .. ">", command, { desc = "Tmux move to " .. direction .. " pane" })
end

vim.keymap.del("n", "<C-\\>")
vim.keymap.set({ "n", "t" }, "<M-\\>", "<cmd>TmuxNavigatePrevious<CR>", { desc = "Tmux move to previous pane" })
