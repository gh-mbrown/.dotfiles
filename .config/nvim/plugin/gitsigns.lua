require("utils.pack").add({
	{ src = _G.git_root .. "lewis6991/gitsigns.nvim" },
})

-- Signs aren't needed for the first frame: load after the first draw.
-- setup() attaches to every buffer that is already loaded.
require("utils.pack").after_draw(function()
	vim.cmd.packadd("gitsigns.nvim")
	require("gitsigns").setup({})
end)
