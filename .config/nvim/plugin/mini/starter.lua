vim.pack.add({
	{ src = _G.mini_root .. "mini.starter" },
}, {
	confirm = false,
	load = function() end,
})

local init_id = vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		vim.schedule(function()
			local path = vim.api.nvim_buf_get_name(0)
			if path == "" or vim.fn.isdirectory(path) == 1 then
				vim.cmd.StarterOpen()
			end
		end)
	end,
})

local pick_section = function()
	return {
		{ name = "Project Files", action = vim.cmd.PickGitFilesTracked, section = "Pick" },
		{ name = "Files", action = vim.cmd.PickFiles, section = "Pick" },
		{ name = "Grep", action = vim.cmd.PickLiveGrep, section = "Pick" },
		{ name = "Help", action = vim.cmd.PickHelp, section = "Pick" },
		{ name = "Branches", action = vim.cmd.PickGitBranches, section = "Pick" },
	}
end

local files_section = function()
	return {
		{ name = "Explorer", action = vim.cmd.FilesOpenCWD, section = "Files" },
	}
end

local git_section = function()
	return {
		{ name = "Status", action = vim.cmd.FugitiveOpen, section = "Git" },
		{ name = "Pull", action = vim.cmd.FugitivePull, section = "Git" },
		{ name = "Diff", action = vim.cmd.FugitiveDiffTool, section = "Git" },
	}
end

local loaded = false
vim.api.nvim_create_user_command("StarterLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.starter")

	local starter = require("mini.starter")
	starter.setup({
		autoopen = false,
		evaluate_single = true,
		items = {
			{ name = "Quit", action = vim.cmd.q, section = "Quit" },
			pick_section(),
			files_section(),
			git_section(),
		},
		content_hooks = {
			starter.gen_hook.adding_bullet(),
			starter.gen_hook.aligning("center", "center"),
		},
	})

	if init_id then
		vim.api.nvim_del_autocmd(init_id)
	end
end, {})

vim.api.nvim_create_user_command("StarterOpen", function()
	vim.cmd.StarterLoad()
	require("mini.starter").open()
end, {})
