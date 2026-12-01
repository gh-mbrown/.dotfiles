vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.statusline" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd("FileType", {
	once = true,
	callback = function()
		vim.cmd.StatuslineLoad()
	end,
})

local function get_statusline()
	local sl = require("mini.statusline")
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
end

local loaded = false
vim.api.nvim_create_user_command("StatuslineLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.statusline")

	require("mini.statusline").setup({
		content = {
			active = get_statusline,
			inactive = get_statusline,
		},
	})
end, {})
