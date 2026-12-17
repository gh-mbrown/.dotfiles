require("utils.pack").add({
	{ src = _G.mini_root .. "mini.files" },
})

local loaded = false
vim.api.nvim_create_user_command("FilesLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.files")

	require("mini.files").setup({
		mappings = {
			close = "<esc>",
			go_in = "<CR>",
			go_in_plus = "<CR>",
			go_out = "-",
			go_out_plus = "-",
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
	vim.cmd.IconsLoad()
end, {})

vim.api.nvim_create_user_command("FilesOpen", function(cmd)
	local file = cmd.args ~= "" and cmd.args or vim.api.nvim_buf_get_name(0)
	vim.cmd.FilesLoad()
	require("mini.files").open(file)
end, { nargs = "?" })

vim.api.nvim_create_user_command("FilesCWD", function()
	vim.cmd.FilesOpen(vim.fn.getcwd())
end, {})

vim.api.nvim_create_user_command("FilesClose", function()
	if not loaded then
		return
	end
	require("mini.files").close()
end, {})

vim.keymap.set("n", "<leader>ff", "<cmd>FilesOpen<CR>", { desc = "Opens File Explorer" })
vim.keymap.set("n", "<leader>fc", "<cmd>FilesCWD<CR>", { desc = "Opens File Explorer CWD" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "directory",
	callback = function(ev)
		vim.schedule(function()
			vim.cmd.FilesOpen(ev.file)
		end)
	end,
})
