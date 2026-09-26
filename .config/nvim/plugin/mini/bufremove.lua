vim.pack.add({
	{ src = _G.git_root .. "nvim-mini/mini.bufremove" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("BufremoveLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("mini.bufremove")
	require("mini.bufremove").setup()
end, {})

vim.api.nvim_create_user_command("BufremoveDelete", function(opts)
	local args = vim.tbl_filter(function(x)
		return x ~= ""
	end, vim.split(opts.args, "%s+"))
	local buf
	local force

	if #args == 0 then
		buf = vim.api.nvim_get_current_buf()
		force = vim.bo[buf].filetype == "terminal"
	elseif #args == 1 then
		buf = tonumber(args[1])
		force = vim.bo[buf].filetype == "terminal"
	elseif #args == 2 then
		buf = tonumber(args[1])
		force = args[2] == "true"
	else
		vim.notify("Too many args", vim.log.levels.ERROR)
		return
	end

	vim.cmd.BufremoveLoad()
	require("mini.bufremove").delete(buf, force)
end, { nargs = "*" })

vim.api.nvim_create_user_command("BufremoveHide", function()
	vim.cmd.BufremoveLoad()
	require("mini.bufremove").unshow_in_window(vim.api.nvim_get_current_win())
end, {})
