require("utils.pack").add({
	{ src = _G.git_root .. "smoka7/hop.nvim" },
})

---Loads Hop and runs the passed function name
---@param fn string
---@param pos string|nil
local function load_hop_run_func(fn, pos)
	pos = pos and pos or nil
	return function(_)
		vim.cmd.HopLoad()
		require("hop")[fn]({ hint_position = require("hop.hint").HintPosition[pos] })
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

vim.api.nvim_create_user_command("HopBegWord", load_hop_run_func("hint_words"), {})
vim.api.nvim_create_user_command("HopPatternM", load_hop_run_func("hint_patterns"), {})
vim.api.nvim_create_user_command("HopEndWord", load_hop_run_func("hint_words", "END"), {})
vim.api.nvim_create_user_command("HopMidWord", load_hop_run_func("hint_words", "MIDDLE"), {})

vim.keymap.set("n", "<leader>ew", "<cmd>HopBegWord<CR>", { desc = "Hop Beginning Word" })
vim.keymap.set("n", "<leader>ep", "<cmd>HopPatternM<CR>", { desc = "Hop Pattern" })
vim.keymap.set("n", "<leader>ee", "<cmd>HopEndWord<CR>", { desc = "Hop End Word" })
vim.keymap.set("n", "<leader>em", "<cmd>HopMidWord<CR>", { desc = "Hop Middle Word" })
