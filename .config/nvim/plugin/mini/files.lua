vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.files" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("FilesLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.files")
	require("mini.files").setup({
		content = {
			prefix = function()
				return ""
			end,
		},
		mappings = {
			go_out = "-",
			go_out_plus = "-",
			go_in = "<CR>",
			go_in_plus = "<CR>",
			close = "<esc>",
		},
		options = {
			use_as_default_explorer = false,
			permanent_delete = false,
		},
		windows = {
			preview = true,
			width_preview = 100,
		},
	})
end, {})
vim.api.nvim_create_user_command("FilesOpenCurrent", function()
	vim.cmd.FilesLoad()
	local files = require("mini.files")
	if files.close() == nil then
		files.open(vim.api.nvim_buf_get_name(0))
	end
end, {})

vim.api.nvim_create_user_command("FilesOpenPWD", function()
	vim.cmd.FilesLoad()
	local files = require("mini.files")
	if files.close() == nil then
		files.open(nil, false)
	end
end, {})

vim.api.nvim_create_user_command("FilesClose", function()
	vim.cmd.FilesLoad()
	local files = require("mini.files")
	if files.get_explorer_state() then
		files.close()
	end
end, {})

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		local name = vim.api.nvim_buf_get_name(0)

		if name ~= "" and vim.fn.isdirectory(name) == 1 then
			vim.cmd.FilesOpenPWD()
		end
	end,
})
