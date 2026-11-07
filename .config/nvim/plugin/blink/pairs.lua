vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "blink.pairs" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("blink.lib")
				vim.cmd.packadd("blink.pairs")
			end
			require("blink.pairs").download()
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

vim.api.nvim_create_user_command("PairsLoad", function()
	vim.cmd.packadd("blink.lib")
	vim.cmd.packadd("blink.pairs")

	require("blink.pairs").setup({
		mappings = {
			cmdline = false,
		},
	})
end, {})

vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	command = "PairsLoad",
})
