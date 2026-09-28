vim.pack.add({
	{ src = _G.git_root .. "nyoom-engineering/oxocarbon.nvim" },
}, {
	confirm = false,
})

vim.api.nvim_create_autocmd("ColorSchemePre", {
	callback = function(args)
		if args.match == "oxocarbon" then
			vim.opt.background = "dark"
		end
	end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function(args)
		if args.match == "oxocarbon" then
			local search = vim.api.nvim_get_hl(0, { name = "IncSearch" })
			vim.api.nvim_set_hl(0, "MiniPickMatchRanges", { fg = search.bg })
			vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", { bg = "none" })
		end
	end,
})
vim.cmd.colorscheme("oxocarbon")
