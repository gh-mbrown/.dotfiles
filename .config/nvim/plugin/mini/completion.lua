vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.completion" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
	once = true,
	callback = function()
		vim.cmd.packadd("mini.completion")
		require("mini.completion").setup({
			delay = {
				completion = 0,
				info = 0,
				signature = 0,
			},
		})
	end,
})
