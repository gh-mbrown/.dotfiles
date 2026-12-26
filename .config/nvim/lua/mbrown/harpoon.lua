local loaded = false
vim.api.nvim_create_user_command("HarpoonLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("harpoon")
	vim.cmd.packadd("plenary.nvim")
	local harpoon = require("harpoon")
	local ext = require("harpoon.extensions")
	harpoon:setup({
		settings = {
			save_on_toggle = true,
			sync_on_ui_close = true,
		},
	})
	harpoon:extend(ext.builtins.highlight_current_file())
	harpoon:extend(ext.builtins.navigate_with_number())
end, {})

vim.api.nvim_create_user_command("HarpoonSelect", function(cmd)
	local num = cmd.args ~= "" and tonumber(cmd.args) or 1
	vim.cmd.HarpoonLoad()
	require("harpoon"):list():select(num)
end, { nargs = 1 })

vim.api.nvim_create_user_command("HarpoonAdd", function()
	vim.cmd.HarpoonLoad()
	require("harpoon"):list():add()
end, {})

vim.api.nvim_create_user_command("HarpoonToggle", function()
	vim.cmd.HarpoonLoad()
	local harpoon = require("harpoon")
	harpoon.ui:toggle_quick_menu(harpoon:list())
end)

for i = 1, 10 do
	vim.keymap.set("n", "<M-" .. i .. ">", "<cmd>HarpoonSelect " .. i .. "<CR>", { desc = "Harpoon Select " .. i })
end
vim.keymap.set("n", "<leader>ha", "<cmd>HarpoonAdd<CR>", { desc = "Harpoon Add" })
vim.keymap.set("n", "<leader>hh", "<cmd>HarpoonToggle<CR>", { desc = "Harpoon Toggle" })
