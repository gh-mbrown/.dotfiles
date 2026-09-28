vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.starter" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("StarterLoad", function()
	if loaded then
		return
	end
	loaded = true
	vim.cmd.packadd("mini.starter")
	local starter = require("mini.starter")

	require("mini.starter").setup({
		evaluate_single = true,
		items = {
			{
				{ name = "Files", action = vim.cmd.PickFiles, section = "Pick" },
				{ name = "Git Files", action = vim.cmd.PickGitFiles, section = "Pick" },
				{ name = "Live Grep", action = vim.cmd.PickLiveGrep, section = "Pick" },
			},
			{
				{ name = "Open", action = vim.cmd.FugitiveOpen, section = "Fugitive" },
				{ name = "Diff", action = vim.cmd.FugitiveDiff, section = "Fugitive" },
				{ name = "Pull", action = vim.cmd.FugitivePull, section = "Fugitive" },
			},
			starter.sections.recent_files(5, true, function(path)
				return " (" .. vim.fn.fnamemodify(path, ":.") .. ")"
			end),
		},
		content_hooks = {
			starter.gen_hook.adding_bullet(),
			starter.gen_hook.indexing("all", { "Pick", "Fugitive" }),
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
