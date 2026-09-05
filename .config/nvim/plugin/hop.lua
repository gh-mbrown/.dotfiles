vim.pack.add({
	{ src = _G.git_root .. "smoka7/hop.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
local function hop_load()
	if loaded then
		return
	end
	loaded = true
	vim.cmd.packadd("hop.nvim")
	require("hop").setup()
end

vim.keymap.set("n", "<leader>ew", function()
	hop_load()
	require("hop").hint_words()
end, { desc = "Hop Word" })
vim.keymap.set("n", "<leader>ep", function()
	hop_load()
	require("hop").hint_patterns()
end, { desc = "Hop Pattern" })
vim.keymap.set("n", "<leader>ee", function()
	hop_load()
	require("hop").hint_words({ hint_position = require("hop.hint").HintPosition.END })
end, { desc = "Hop Word End" })
vim.keymap.set("n", "<leader>em", function()
	hop_load()
	require("hop").hint_words({ hint_position = require("hop.hint").HintPosition.MIDDLE })
end, { desc = "Hop Word Middle" })
