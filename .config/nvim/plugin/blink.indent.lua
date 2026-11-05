vim.pack.add({
	{ src = _G.git_root .. "saghen/blink.indent" },
}, {
	confirm = false,
	load = function() end,
})

local disabled_filetypes = {
	"undotree",
	"oil",
}

local loaded = false
vim.api.nvim_create_user_command("IndentLoad", function()
	if loaded then
		return
	end
	loaded = true
	vim.cmd.packadd("blink.indent")
	require("blink.indent").setup()
end, {})

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local buf = args.buf
		if vim.tbl_contains(disabled_filetypes, vim.bo[buf].filetype) then
			vim.b[buf].indent_guide = false
			return
		end
		vim.cmd.IndentLoad()
	end,
})
