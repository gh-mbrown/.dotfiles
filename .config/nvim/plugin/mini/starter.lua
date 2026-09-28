vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.starter" },
}, {
	confirm = false,
	load = function() end,
})

vim.api.nvim_create_user_command("StarterLoad", function()
	vim.cmd.packadd("mini.starter")
	local starter = require("mini.starter")

	require("mini.starter").setup({
		evaluate_single = true,
		items = {
			{
				{ name = "Files", action = vim.cmd.PickFiles, section = "Pick" },
				{ name = "Git Files", action = vim.cmd.PickGitFiles, section = "Pick" },
				{ name = "Live Grep", action = vim.cmd.PickLiveGrep, section = "Pick" },
				{ name = "Diagnostics", action = vim.cmd.PickDiagnostics, section = "Pick" },
			},
			{ name = "Fugitive", action = vim.cmd.FugitiveOpen, section = "Fugitive" },
			{ name = "Open", action = vim.cmd.FilesOpenPWD, section = "Explorer" },
			starter.sections.recent_files(5, true, function(path)
				return " (" .. vim.fn.fnamemodify(path, ":.") .. ")"
			end),
		},
		content_hooks = {
			starter.gen_hook.adding_bullet(),
			starter.gen_hook.indexing("all", { "Explorer", "Pick", "Fugitive" }),
			starter.gen_hook.aligning("center", "center"),
		},
	})
end, {})

vim.api.nvim_create_user_command("StarterOpen", function()
	vim.cmd.StarterLoad()
	require("mini.starter").open()
end, {})

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		local name = vim.api.nvim_buf_get_name(0)

		if name == "" then
			vim.cmd.StarterOpen()
		end
	end,
})
