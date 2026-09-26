vim.pack.add({
	{ src = _G.git_root .. "smoka7/hop.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("HopLoad", function()
	if loaded then
		return
	end
	loaded = true
	vim.cmd.packadd("hop.nvim")
	require("hop").setup()
end, {})

vim.api.nvim_create_user_command("HopBegWord", function()
	vim.cmd.HopLoad()
	require("hop").hint_words()
end, {})

vim.api.nvim_create_user_command("HopPatternM", function()
	vim.cmd.HopLoad()
	require("hop").hint_patterns()
end, {})

vim.api.nvim_create_user_command("HopEndWord", function()
	vim.cmd.HopLoad()
	require("hop").hint_words({ hint_position = require("hop.hint").HintPosition.END })
end, {})

vim.api.nvim_create_user_command("HopMidWord", function()
	vim.cmd.HopLoad()
	require("hop").hint_words({ hint_position = require("hop.hint").HintPosition.MIDDLE })
end, {})
