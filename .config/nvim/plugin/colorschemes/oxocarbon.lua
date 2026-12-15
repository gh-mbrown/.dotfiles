require("utils.pack").add({
	{ src = _G.git_root .. "nyoom-engineering/oxocarbon.nvim" },
})

vim.api.nvim_create_autocmd("ColorSchemePre", {
	once = true,
	pattern = "oxocarbon",
	callback = function()
		vim.cmd.packadd("oxocarbon.nvim")
	end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "oxocarbon",
	callback = function()
		local oxocarbon = require("oxocarbon").oxocarbon

		-- Misc
		local cursor_line = vim.api.nvim_get_hl(0, { name = "CursorLine" })
		local set_line_nr = function()
			local line_nr = vim.api.nvim_get_hl(0, { name = "LineNr" })
			line_nr.bg = "none"
			line_nr.fg = oxocarbon.base04
			return line_nr
		end
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
		vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
		vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
		vim.api.nvim_set_hl(0, "LineNr", set_line_nr())
		vim.api.nvim_set_hl(0, "CursorLineNr", { fg = oxocarbon.base12, bold = true })

		-- Mini Pick
		vim.api.nvim_set_hl(0, "MiniPickPreviewLine", cursor_line)
		vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", cursor_line)
		vim.api.nvim_set_hl(0, "MiniPickBorderText", { bg = oxocarbon.base14, fg = oxocarbon.base00, bold = true })
		vim.api.nvim_set_hl(0, "MiniPickMatchRanges", { fg = oxocarbon.base12, bold = true })

		-- Mini Statusline
		vim.api.nvim_set_hl(
			0,
			"MiniStatuslineModeNormal",
			{ bg = oxocarbon.base09, fg = oxocarbon.base00, bold = true }
		)
		vim.api.nvim_set_hl(
			0,
			"MiniStatuslineModeInsert",
			{ bg = oxocarbon.base12, fg = oxocarbon.base00, bold = true }
		)
		vim.api.nvim_set_hl(
			0,
			"MiniStatuslineModeVisual",
			{ bg = oxocarbon.base14, fg = oxocarbon.base00, bold = true }
		)
		vim.api.nvim_set_hl(0, "MiniStatuslineModeOther", { bg = oxocarbon.base06, fg = oxocarbon.base00, bold = true })
		vim.api.nvim_set_hl(0, "MiniStatuslineDevInfo", { bg = oxocarbon.base01 })
		vim.api.nvim_set_hl(0, "MiniStatuslineFileinfo", { bg = oxocarbon.base01 })
		vim.api.nvim_set_hl(0, "MiniStatuslineFilename", { bg = oxocarbon.base00 })

		-- Hop
		vim.api.nvim_set_hl(0, "HopNextKey", { fg = oxocarbon.base12, bold = true })
		vim.api.nvim_set_hl(0, "HopNextKey1", { fg = oxocarbon.base12, bold = true })
		vim.api.nvim_set_hl(0, "HopNextKey2", { fg = oxocarbon.base14 })
	end,
})
