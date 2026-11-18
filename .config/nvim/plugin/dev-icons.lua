vim.pack.add({
	{ src = _G.git_root .. "nvim-tree/nvim-web-devicons" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("IconsLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("nvim-web-devicons")
	require("nvim-web-devicons").setup()
end, {})
