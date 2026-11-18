vim.pack.add({
	{ src = _G.git_root .. "olivercederborg/poimandres.nvim" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd("ColorSchemePre", {
	once = true,
	callback = function(args)
		if args.match ~= "poimandres" then
			return
		end

		vim.cmd.packadd("poimandres.nvim")

		require("poimandres").setup({
			bold_vert_split = true,
			disable_italics = true,
			groups = {
				border = "teal1",
				panel = "background2",
			},
		})
	end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function(args)
		if args.match ~= "poimandres" then
			return
		end

		local cl = vim.api.nvim_get_hl(0, { name = "CursorLine" })
		vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cl)
		vim.api.nvim_set_hl(0, "MiniPickCurrentLine", cl)
		vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
	end,
})
