vim.pack.add({
	{ src = _G.git_root .. "saghen/blink.indent" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	group = vim.api.nvim_create_augroup("lazy_blink_indent", {}),
	callback = function(args)
		local bo = vim.bo[args.buf]
		if bo.buftype ~= "" or bo.filetype == "" or vim.tbl_contains(_G.ignore_files, bo.filetype) then
			return
		end

		vim.cmd.packadd("blink.indent")
		require("blink.indent").setup({})
		return true
	end,
})
