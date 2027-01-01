local function load_hop_run_func(func, pos)
	return function()
		vim.cmd.HopLoad()
		require("hop")[func]({ hint_position = require("hop.hint").HintPosition[pos] })
	end
end

local loaded = false
vim.api.nvim_create_user_command("HopLoad", function()
	if loaded then
		return
	end
	loaded = true
	vim.cmd.packadd("hop.nvim")
	require("hop").setup()
end, {})

vim.keymap.set("n", "<leader>ew", load_hop_run_func("hint_words"), { desc = "Hop Beginning Word" })
vim.keymap.set("n", "<leader>ep", load_hop_run_func("hint_patterns"), { desc = "Hop Pattern" })
vim.keymap.set("n", "<leader>ee", load_hop_run_func("hint_words", "END"), { desc = "Hop End Word" })
vim.keymap.set("n", "<leader>em", load_hop_run_func("hint_words", "MIDDLE"), { desc = "Hop Middle Word" })
