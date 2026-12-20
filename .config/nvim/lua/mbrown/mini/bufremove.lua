local loaded = false
vim.api.nvim_create_user_command("BufremoveLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.bufremove")
	require("mini.bufremove").setup()
end, {})

---Whether every window of `tab` (floating ones aside) shows `buf`
---@param tab integer
---@param buf integer
local function tab_only_shows(tab, buf)
	return vim.iter(vim.api.nvim_tabpage_list_wins(tab))
		:filter(function(win)
			return vim.api.nvim_win_get_config(win).relative == ""
		end)
		:all(function(win)
			return vim.api.nvim_win_get_buf(win) == buf
		end)
end

---Closes every tab that only shows `buf`, so deleting a buffer opened in its own tab closes the tab
---instead of leaving it with another buffer. Never closes the last tab.
---@param buf integer
local function close_tabs_showing(buf)
	for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
		if #vim.api.nvim_list_tabpages() == 1 then
			return
		end
		if tab_only_shows(tab, buf) then
			vim.cmd.tabclose(vim.api.nvim_tabpage_get_number(tab))
		end
	end
end

vim.api.nvim_create_user_command("BufremoveDelete", function(cmd)
	vim.cmd.BufremoveLoad()
	local buf = cmd.args ~= "" and tonumber(cmd.args) or vim.api.nvim_get_current_buf()
	close_tabs_showing(buf)
	if not vim.api.nvim_buf_is_valid(buf) then
		return
	end
	require("mini.bufremove").delete(buf, vim.bo[buf].filetype == "terminal")
end, { nargs = "?" })

vim.api.nvim_create_user_command("BufremoveWipeout", function(cmd)
	vim.cmd.BufremoveLoad()
	local buf = cmd.args ~= "" and tonumber(cmd.args) or vim.api.nvim_get_current_buf()
	close_tabs_showing(buf)
	if not vim.api.nvim_buf_is_valid(buf) then
		return
	end
	require("mini.bufremove").wipeout(buf, vim.bo[buf].filetype == "terminal")
end, { nargs = "?" })

vim.api.nvim_create_user_command("BufremoveHide", function()
	vim.cmd.BufremoveLoad()
	-- Only the current tab: hiding is about this window, other tabs keep showing the buffer
	if #vim.api.nvim_list_tabpages() > 1 and tab_only_shows(0, vim.api.nvim_get_current_buf()) then
		vim.cmd.tabclose()
		return
	end
	require("mini.bufremove").unshow_in_window()
end, {})

vim.keymap.set("n", "<leader>bd", "<cmd>BufremoveDelete<CR>", { desc = "Delete current buffer" })
vim.keymap.set("n", "<leader>bw", "<cmd>BufremoveWipeout<CR>", { desc = "Wipeout current buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>BufremoveHide<CR>", { desc = "Hide current buffer" })
vim.keymap.set("t", "<C-x>", "<cmd>BufremoveDelete<CR>", { desc = "Delete current buffer terminal" })
