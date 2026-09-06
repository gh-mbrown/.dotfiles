vim.pack.add({
	{ src = _G.git_root .. "NeogitOrg/neogit" },
	{ src = _G.git_root .. "sindrets/diffview.nvim" },
}, {
	confirm = false,
	load = function() end,
})

local loaded = false
local function load_neogit()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("neogit")
	vim.cmd.packadd("diffview.nvim")

	require("neogit").setup()
end

vim.keymap.set("n", "<leader>gg", function()
	load_neogit()
	require("neogit").open()
end, { desc = "Open Neogit" })
vim.keymap.set("n", "<leader>gd", function()
	load_neogit()
	require("neogit").open({ "diff" })
end)
vim.keymap.set("n", "<leader>gb", function()
	load_neogit()
	require("neogit").open({ "branch" })
end)
vim.keymap.set("n", "<leader>gl", function()
	load_neogit()
	require("neogit").open({ "log" })
end)
vim.keymap.set("n", "<leader>gs", function()
	load_neogit()
	require("neogit").open({ "stash" })
end)
