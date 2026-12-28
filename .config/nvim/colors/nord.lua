vim.g.colors_name = "nord"

local nord0 = "#2e3440"
local nord1 = "#3b4252"
local nord2 = "#434c5e"
local nord3 = "#4c566a"
local nord4 = "#d8dee9"
local nord5 = "#e5e9f0"
local nord6 = "#eceff4"
local nord7 = "#8fbcbb"
local nord8 = "#88c0d0"
local nord9 = "#81a1c1"
local nord10 = "#5e81ac"
local nord11 = "#bf616a"
local nord12 = "#d08770"
local nord13 = "#ebcb8b"
local nord14 = "#a3be8c"
local nord15 = "#b48ead"

vim.g.terminal_color_0 = nord0
vim.g.terminal_color_1 = nord1
vim.g.terminal_color_2 = nord2
vim.g.terminal_color_3 = nord3
vim.g.terminal_color_4 = nord4
vim.g.terminal_color_5 = nord5
vim.g.terminal_color_6 = nord6
vim.g.terminal_color_7 = nord7
vim.g.terminal_color_8 = nord8
vim.g.terminal_color_9 = nord9
vim.g.terminal_color_10 = nord10
vim.g.terminal_color_11 = nord11
vim.g.terminal_color_12 = nord12
vim.g.terminal_color_13 = nord13
vim.g.terminal_color_14 = nord14
vim.g.terminal_color_15 = nord15

local highlights = {
	Normal = { fg = nord4, bg = nord0 },
	Bold = { bold = true },
	Italic = { italic = true },
	Underlined = { underline = true },

	-- Editor
	NormalFloat = { link = "Normal" },
	Attribute = { fg = nord4 },
	ColorColumn = { bg = nord1 },
	CursorLine = { bg = nord1 },
	Error = { fg = nord4, bg = nord11 },
	FloatBorder = { fg = nord4 },
}

for group, opts in pairs(highlights) do
	vim.api.nvim_set_hl(0, group, opts)
end
