vim.pack.add({
	{ src = _G.git_root .. "lewis6991/gitsigns.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
local function load_gitsigns()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("gitsigns.nvim")
	require("gitsigns").setup({
		current_line_blame = true,
		current_line_blame_opts = {
			delay = 0,
		},
	})
end

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	once = true,
	callback = function(args)
		if vim.bo[args.buf].buftype ~= "" then
			return
		end

		local root = vim.fs.root(args.buf, { ".git" })
		if root then
			load_gitsigns()
		end
	end,
})
