-- Custom Nord colorscheme. Shadows the `nordtheme/vim` plugin of the same name.
--
-- plugin/nord.fnl still runs on top of this: it copies CursorLine into the
-- MiniPick groups, then clears CursorLine. That is why CursorLine has a
-- background here.

vim.cmd("highlight clear")
vim.o.background = "dark"
vim.g.colors_name = "nord"

-- Polar Night
local nord0 = "#2e3440"
local nord1 = "#3b4252"
local nord2 = "#434c5e"
local nord3 = "#4c566a"
local nord3_bright = "#616e88"
-- Snow Storm
local nord4 = "#d8dee9"
local nord5 = "#e5e9f0"
local nord6 = "#eceff4"
-- Frost
local nord7 = "#8fbcbb"
local nord8 = "#88c0d0"
local nord9 = "#81a1c1"
local nord10 = "#5e81ac"
-- Aurora
local nord11 = "#bf616a" -- red
local nord12 = "#d08770" -- orange
local nord13 = "#ebcb8b" -- yellow
local nord14 = "#a3be8c" -- green
local nord15 = "#b48ead" -- purple

-- Terminal colors 0-15
for i, color in ipairs({
	nord1,
	nord11,
	nord14,
	nord13,
	nord9,
	nord15,
	nord8,
	nord5,
	nord3,
	nord11,
	nord14,
	nord13,
	nord9,
	nord15,
	nord7,
	nord6,
}) do
	vim.g["terminal_color_" .. (i - 1)] = color
end

local highlights = {
	-- Editor
	Normal = { fg = nord4, bg = nord0 },
	NormalFloat = { link = "Normal" },
	FloatBorder = { fg = nord4 },
	FloatTitle = { link = "Title" },
	Bold = { bold = true },
	Italic = { italic = true },
	Underlined = { underline = true },
	ColorColumn = { bg = nord1 },
	Conceal = { fg = nord3 },
	Cursor = { fg = nord0, bg = nord4 },
	CursorColumn = { bg = nord1 },
	CursorLine = { bg = "none" },
	Directory = { fg = nord8 },
	EndOfBuffer = { fg = nord1 },
	Error = { fg = nord4, bg = nord11 },
	MatchParen = { fg = nord8, bg = nord3, bold = true },
	NonText = { fg = nord2 },
	SpecialKey = { fg = nord3 },
	TermCursorNC = { bg = nord1 },
	Title = { fg = nord4 },
	Visual = { bg = nord2 },
	VisualNOS = { bg = nord2 },
	WinSeparator = { fg = nord4, bg = nord0 },
	VertSplit = { link = "WinSeparator" },

	-- Gutter
	LineNr = { fg = nord3 },
	CursorLineNr = { fg = nord4 },
	SignColumn = { fg = nord1, bg = nord0 },
	FoldColumn = { fg = nord3, bg = nord0 },
	Folded = { fg = nord3, bg = nord1, bold = true },

	-- Popup menu
	Pmenu = { link = "Normal" },
	PmenuSbar = { fg = nord4, bg = nord2 },
	PmenuSel = { link = "Visual" },
	-- PmenuSel = { fg = nord3, bg = nord8 },
	PmenuThumb = { fg = nord8, bg = nord3 },
	WildMenu = { fg = nord8, bg = nord1 },

	-- Search
	Search = { fg = nord1, bg = nord8 },
	IncSearch = { fg = nord6, bg = nord10, underline = true },
	CurSearch = { link = "IncSearch" },
	QuickFixLine = { fg = nord8, bg = nord1 },

	-- Status line, tabs, window bar
	StatusLine = { fg = nord4, bg = nord1 },
	-- StatusLineNC = { fg = nord4, bg = nord1 },
	StatusLineTerm = { link = "StatusLine" },
	-- StatusLineTermNC = { link = "StatusLineNC" },
	TabLine = { fg = nord4, bg = nord1 },
	TabLineFill = { fg = nord4, bg = nord1 },
	TabLineSel = { fg = nord8, bg = nord3 },
	WinBar = { fg = nord4, bold = true },
	WinBarNC = { fg = nord3_bright },

	-- Messages
	ErrorMsg = { fg = nord4, bg = nord11 },
	WarningMsg = { fg = nord0, bg = nord13 },
	ModeMsg = { fg = nord4 },
	MoreMsg = { fg = nord8 },
	Question = { fg = nord4 },
	healthError = { fg = nord11, bg = nord1 },
	healthSuccess = { fg = nord14, bg = nord1 },
	healthWarning = { fg = nord13, bg = nord1 },

	-- Spelling
	SpellBad = { fg = nord11, bg = nord0, undercurl = true, sp = nord11 },
	SpellCap = { fg = nord13, bg = nord0, undercurl = true, sp = nord13 },
	SpellLocal = { fg = nord5, bg = nord0, undercurl = true, sp = nord5 },
	SpellRare = { fg = nord6, bg = nord0, undercurl = true, sp = nord6 },

	-- Syntax
	Annotation = { link = "Decorator" },
	Boolean = { fg = nord9 },
	Character = { fg = nord14 },
	Comment = { fg = nord3_bright },
	Conditional = { fg = nord9 },
	Constant = { fg = nord4 },
	Decorator = { fg = nord12 },
	Define = { fg = nord9 },
	Delimiter = { fg = nord6 },
	Exception = { fg = nord9 },
	Float = { fg = nord15 },
	Function = { fg = nord8 },
	Identifier = { fg = nord4 },
	Include = { fg = nord9 },
	Keyword = { fg = nord9 },
	Label = { fg = nord9 },
	Macro = { link = "Define" },
	Number = { fg = nord15 },
	Operator = { fg = nord9 },
	PreCondit = { link = "PreProc" },
	PreProc = { fg = nord9 },
	Repeat = { fg = nord9 },
	Special = { fg = nord4 },
	SpecialChar = { fg = nord13 },
	SpecialComment = { fg = nord8 },
	Statement = { fg = nord9, bold = true },
	StorageClass = { fg = nord9 },
	String = { fg = nord14 },
	Structure = { fg = nord9 },
	Tag = { fg = nord4 },
	Todo = { fg = nord13, bold = true },
	Type = { fg = nord9 },
	Typedef = { fg = nord9 },

	-- Treesitter (captures not listed fall back to the syntax groups above)
	["@variable"] = { link = "Identifier" },
	["@variable.builtin"] = { link = "Keyword" },
	["@function.builtin"] = { link = "Function" },
	["@string.regexp"] = { link = "SpecialChar" },
	["@string.escape"] = { link = "SpecialChar" },
	["@attribute"] = { link = "Decorator" },
	["@markup.heading"] = { fg = nord8 },
	["@markup.link"] = { fg = nord8, underline = true },
	["@markup.raw"] = { fg = nord7 },

	-- Diagnostics
	DiagnosticError = { fg = nord11 },
	DiagnosticWarn = { fg = nord13 },
	DiagnosticInfo = { fg = nord8 },
	DiagnosticHint = { fg = nord10 },
	DiagnosticOk = { fg = nord14 },
	DiagnosticUnderlineError = { fg = nord11, undercurl = true, sp = nord11 },
	DiagnosticUnderlineWarn = { fg = nord13, undercurl = true, sp = nord13 },
	DiagnosticUnderlineInfo = { fg = nord8, undercurl = true, sp = nord8 },
	DiagnosticUnderlineHint = { fg = nord10, undercurl = true, sp = nord10 },
	DiagnosticUnderlineOk = { undercurl = true, sp = nord14 },
	DiagnosticDeprecated = { strikethrough = true, sp = nord11 },

	-- LSP
	LspReferenceText = { bg = nord3 },
	LspReferenceRead = { bg = nord3 },
	LspReferenceWrite = { bg = nord3 },
	LspSignatureActiveParameter = { fg = nord8, underline = true },
	LspCodeLens = { fg = nord3_bright },

	-- Diff (uniform background, as set by g:nord_uniform_diff_background)
	DiffAdd = { fg = nord14, bg = nord0 },
	DiffChange = { fg = nord13, bg = nord0 },
	DiffDelete = { fg = nord11, bg = nord0, bold = true },
	DiffText = { fg = nord9, bg = nord0 },
	Added = { fg = nord14 },
	Changed = { fg = nord13 },
	Removed = { fg = nord11 },
	diffAdded = { link = "DiffAdd" },
	diffChanged = { link = "DiffChange" },
	diffRemoved = { link = "DiffDelete" },

	-- Fugitive / git commit
	gitcommitDiscardedFile = { fg = nord11 },
	gitcommitUntrackedFile = { fg = nord11 },
	gitcommitSelectedFile = { fg = nord14 },

	-- Help
	helpBar = { fg = nord3 },
	helpHyperTextJump = { fg = nord8, underline = true },

	-- Hop
	HopNextKey = { fg = nord13, bold = true }, -- single-key hint
	HopNextKey1 = { fg = nord8, bold = true }, -- first key of a longer hint
	HopNextKey2 = { fg = nord9 }, -- remaining keys
	HopUnmatched = { fg = nord3_bright }, -- dimmed text
	HopCursor = { link = "Cursor" },
	HopPreview = { link = "IncSearch" },

	-- Mini.pick (plugin/nord.fnl sets the same values)
	MiniPickMatchCurrent = { bg = nord1 },
	MiniPickPreviewLine = { bg = nord1 },
}

for group, opts in pairs(highlights) do
	vim.api.nvim_set_hl(0, group, opts)
end
