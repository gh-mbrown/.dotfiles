require("utils.pack").add({
	{ src = _G.mini_root .. "mini.input" },
})

local loaded = false
vim.api.nvim_create_user_command("InputLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.input")

	local input = require("mini.input")
	input.setup({
		handlers = {
			key = function(state, key)
				vim.print(key)
				-- Ctrl + D
				if key == "\4" then
					state.input, state.caret = "", 1
				-- Ctrl + H
				elseif key == "\8" then
					state.caret = 1
				-- CTRL + L
				elseif key == "\12" then
					state.caret = string.len(state.input) + 1
				else
					return input.default_key(state, key)
				end
			end,
		},
		scope = "cursor",
	})
end, {})

vim.ui.input = function(...)
	vim.cmd.InputLoad()
	require("mini.input").ui_input(...)
end
