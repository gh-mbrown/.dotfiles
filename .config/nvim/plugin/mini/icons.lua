require("utils.pack").add({
	{ src = _G.mini_root .. "mini.icons" },
})

local loaded = false
vim.api.nvim_create_user_command("IconsLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.icons")
	require("mini.icons").setup()
end, {})
