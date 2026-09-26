vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.input" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("InputLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.input")
	require("mini.input").setup({
		scope = "cursor",
	})
end, {})

lazy_input = function(opts, on_confirm)
	vim.cmd.InputLoad()
	local real_input = vim.ui.input

	if real_input == lazy_input then
		error("mini.input failed to install vim.ui.input")
	end

	return real_input(opts, on_confirm)
end

vim.ui.input = lazy_input
