-- Signs aren't needed for the first frame: load after the first draw.
-- setup() attaches to every buffer that is already loaded.
-- Look to make this better
vim.api.nvim_create_autocmd("UIEnter", {
	once = true,
	callback = function()
		vim.defer_fn(function()
			vim.cmd.packadd("gitsigns.nvim")
			require("gitsigns").setup({})
		end, 1)
	end,
})
