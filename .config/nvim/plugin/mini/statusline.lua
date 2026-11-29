vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.statusline" },
}, {
	confirm = false,
	load = function() end,
})

local init_id = vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		if vim.tbl_contains(_G.ignore_files, args.match, {}) then
			return
		end
		vim.cmd.StatuslineLoad()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		if vim.tbl_contains(_G.ignore_files, args.match, {}) then
			vim.b[args.buf].ministatusline_disable = true
		end
	end,
})

local loaded = false
vim.api.nvim_create_user_command("StatuslineLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.statusline")

	local sl = require("mini.statusline")
	sl.setup({
		content = {
			active = function()
				local filetype = vim.bo[vim.api.nvim_get_current_buf()].filetype
				local icon = require("utils").icons.get_icon_filetype(filetype)
				local mode, mode_hl = sl.section_mode({ trunc_width = 0 })
				local lsp = sl.section_lsp({})
				local dia = sl.section_diagnostics({
					trunc_width = 0,
					signs = {
						ERROR = "!",
						WARN = "?",
						INFO = "@",
						HINT = "*",
					},
				})

				return sl.combine_groups({
					{ hl = mode_hl, strings = { string.upper(mode) } },
					{ hl = "MiniStatuslineDevinfo", strings = { lsp, dia } },
					"%<",
					{ hl = "MiniStatuslineFilename", strings = { "%f%m%r" } },
					"%=",
					{ hl = "MiniStatuslineFileinfo", strings = { "%l|%v" } },
					{ hl = mode_hl, strings = { icon and icon .. " " .. filetype or filetype } },
				})
			end,
			inactive = function()
				return sl.combine_groups({
					{ hl = "MiniStatuslineFilename", strings = { "%f%m%r" } },
				})
			end,
		},
	})

	if init_id then
		vim.api.nvim_del_autocmd(init_id)
	end
end, {})
