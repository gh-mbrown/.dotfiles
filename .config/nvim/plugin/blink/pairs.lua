vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name == "blink.pairs" and (ev.data.kind == "install" or ev.data.kind == "update") then
			vim.schedule(function()
				vim.cmd.packadd("blink.lib")
				vim.cmd.packadd("blink.pairs")
				require("blink.pairs").download()
			end)
		end
	end,
})

require("utils.pack").add({
	{ src = _G.git_root .. "saghen/blink.lib" },
	{ src = _G.git_root .. "saghen/blink.pairs", range = "*" },
})

local loaded = false
vim.api.nvim_create_user_command("PairsLoad", function()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("blink.lib")
	vim.cmd.packadd("blink.pairs")
	require("blink.pairs").setup()
end, {})

vim.api.nvim_create_autocmd("InsertEnter", { once = true, command = "PairsLoad" })
-- vim.api.nvim_create_autocmd("CursorHold", {
-- 	callback = function(args)
-- 		local bo = vim.bo[args.buf]
-- 		if bo.buftype ~= "" or bo.filetype == "" or vim.tbl_contains(_G.ignore_files, bo.filetype) then
-- 			return
-- 		end
-- 		vim.cmd.PairsLoad()
-- 	end,
-- })
