vim.pack.add({
	{ src = _G.git_root .. "ThePrimeagen/harpoon", version = "harpoon2" },
	{ src = _G.git_root .. "nvim-lua/plenary.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
local function load_harpoon()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("harpoon")
	vim.cmd.packadd("plenary.nvim")

	local harpoon = require("harpoon")
	harpoon.setup({
		settings = {
			save_on_toggle = true,
			sync_on_ui_close = true,
		},
	})

	local ext = require("harpoon.extensions")
	harpoon:extend(ext.builtins.highlight_current_file())
	harpoon:extend(ext.builtins.navigate_with_number())
end

vim.keymap.set("n", "<leader>hh", function()
	load_harpoon()
	vim.cmd.CloseFileExplorer()
	local harpoon = require("harpoon")
	harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon Toggle" })
vim.keymap.set("n", "<leader>ha", function()
	load_harpoon()
	vim.cmd.CloseFileExplorer()
	require("harpoon"):list():add()
end, { desc = "Harpoon Add" })

for i = 1, 9 do
	vim.keymap.set("n", "<leader>h" .. i, function()
		load_harpoon()
		vim.cmd.CloseFileExplorer()
		require("harpoon"):list():select(i)
	end, { desc = "Harpoon " .. i })
end
