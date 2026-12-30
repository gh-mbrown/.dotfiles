_G.ignore_files = {
	"undotree",
	"git",
	"gitcommit",
	"help",
	"qf",
	"query",
	"diff",
	"directory",
}

vim.loader.enable()
vim.g.mapleader = " "

-- Reading ShaDa (registers, marks, history) is slow: do it after the first draw
if vim.o.shadafile ~= "NONE" then
	local shada = vim.o.shada
	vim.o.shada = ""
	vim.api.nvim_create_autocmd("UIEnter", {
		once = true,
		callback = function()
			vim.defer_fn(function()
				vim.o.shada = shada
				vim.cmd("silent! rshada")
			end, 1)
		end,
	})
end

require("options")
require("keymaps")
require("autocmds")
