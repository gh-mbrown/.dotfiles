vim.api.nvim_create_user_command("PairsDownload", function()
	vim.cmd.packadd("blink.lib")
	vim.cmd.packadd("blink.pairs")
	require("blink.pairs").download()
end, {})

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name == "blink.pairs" and ev.data.kind == "update" then
			vim.schedule(vim.cmd.PairsDownload)
		end
	end,
})

vim.pack.add({
	{ src = _G.git_root .. "saghen/blink.lib" },
	{ src = _G.git_root .. "saghen/blink.pairs", version = vim.version.range("*") },
}, {
	confirm = false,
	load = function() end,
})

local group = vim.api.nvim_create_augroup("lazy_blink_pairs", {})

local loaded = false
vim.api.nvim_create_user_command("PairsLoad", function()
	if loaded then
		return
	end
	loaded = false

	vim.cmd.packadd("blink.lib")
	vim.cmd.packadd("blink.pairs")
	require("blink.pairs").setup()
	vim.api.nvim_del_augroup_by_id(group)
end)

vim.api.nvim_create_autocmd("InsertEnter", { group = group, callback = vim.cmd.PairsLoad })
vim.api.nvim_create_autocmd("CmdlineEnter", { group = group, pattern = ":", callback = vim.cmd.PairsLoad })
vim.api.nvim_create_autocmd("CursorHold", {
	group = group,
	callback = function(args)
		local bo = vim.bo[args.buf]
		if bo.buftype ~= "" or bo.filetype == "" or vim.tbl_contains(_G.ignore_files, bo.filetype) then
			return
		end
		vim.cmd.PairsLoad()
	end,
})
