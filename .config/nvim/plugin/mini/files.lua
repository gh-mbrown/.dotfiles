vim.pack.add({
	{ src = _G.mini_root .. "mini.files" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		vim.schedule(function()
			local buf = vim.api.nvim_get_current_buf()
			local path = vim.api.nvim_buf_get_name(buf)
			if path ~= "" and vim.fn.isdirectory(path) == 1 then
				vim.bo[buf].bufhidden = "wipe"
				vim.bo[buf].buflisted = false
				vim.cmd.FilesOpen(path)
			end
		end)
	end,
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
		},
		windows = {
			preview = true,
			width_preview = 80,
		},
	})
	vim.cmd.IconsLoad()
end, {})

vim.api.nvim_create_user_command("FilesOpen", function(cmd)
	local path = cmd.args ~= "" and cmd.args or vim.api.nvim_buf_get_name(0)
	vim.cmd.FilesLoad()
	require("mini.files").open(path)
end, { nargs = "?" })

vim.api.nvim_create_user_command("FilesOpenCWD", function()
	vim.cmd.FilesOpen(vim.fn.getcwd())
end, {})

vim.api.nvim_create_user_command("FilesClose", function()
	vim.cmd.FilesLoad()
	require("mini.files").close()
end, {})

vim.keymap.set("n", "<leader>ff", "<cmd>FilesOpen<CR>", { desc = "Open Mini Files" })
vim.keymap.set("n", "<leader>fp", "<cmd>FilesOpenCWD<CR>", { desc = "Open Mini Files PWD" })
