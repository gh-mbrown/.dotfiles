vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			require("nvim-treesitter")
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	{ src = _G.git_root .. "nvim-treesitter/nvim-treesitter" },
	{ src = _G.git_root .. "nvim-treesitter/nvim-treesitter-textobjects" },
}, {
	confirm = false,
	load = function() end,
})

local function new_treesitter()
	local ts = require("nvim-treesitter")
	local remaps = {
		cs = "c_sharp",
		jsonc = "json",
		sh = "bash",
		help = "vimdoc",
	}
	local ft = vim.bo.filetype
	local rft = remaps[ft] or ft
	if not vim.tbl_contains(ts.get_installed(), rft) and vim.tbl_contains(ts.get_available(), rft) then
		ts.install({ rft })
	end
	pcall(vim.treesitter.start)
end

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	once = true,
	callback = function()
		vim.cmd.packadd("nvim-treesitter")
		vim.cmd.packadd("nvim-treesitter-context")

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "*",
			callback = function()
				new_treesitter()
			end,
		})

		vim.keymap.set("n", "<leader>tu", vim.cmd.TSUpdate, { desc = "Update Treesitter" })
		vim.keymap.set("n", "<leader>tt", function()
			require("utils").buffer.list_to_buffer(require("nvim-treesitter").get_installed())
		end, { desc = "List Installed Treesitter Parser" })
		vim.keymap.set("n", "<leader>ti", "<cmd>InspectTree<CR>", { desc = "Inspect Treesitter Tree" })
		vim.keymap.set("n", "<leader>te", "<cmd>EditQuery<CR>", { desc = "Edit Treesitter Query" })
		new_treesitter()
	end,
})

local loaded = false
local function load_textobjects()
	if loaded then
		return
	end
	loaded = true

	vim.cmd.packadd("nvim-treesitter-textobjects")
	require("nvim-treesitter-textobjects").setup()
end

vim.keymap.set({ "x", "o" }, "am", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
end, {
	desc = "Select Function Outer",
})
vim.keymap.set({ "x", "o" }, "im", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
end, {
	desc = "Select Function Inner",
})
vim.keymap.set({ "x", "o" }, "ac", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
end, {
	desc = "Select Class Outer",
})
vim.keymap.set({ "x", "o" }, "ic", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
end, {
	desc = "Select Class Inner",
})
vim.keymap.set({ "x", "o" }, "al", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@loop.outer", "textobjects")
end, {
	desc = "Select Loop Outer",
})
vim.keymap.set({ "x", "o" }, "il", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@loop.inner", "textobjects")
end, {
	desc = "Select Loop Inner",
})
vim.keymap.set({ "x", "o" }, "ac", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@conditional.outer", "textobjects")
end, { desc = "Select Conditional Outer" })
vim.keymap.set({ "x", "o" }, "ic", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@conditional.inner", "textobjects")
end, { desc = "Select Conitional Inner" })
vim.keymap.set({ "x", "o" }, "as", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
end, { desc = "Select Local Scope" })
vim.keymap.set("n", "<leader>ts", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner")
end, { desc = "Swap Parameter Inner" })
vim.keymap.set("n", "<leader>tS", function()
	load_textobjects()
	require("nvim-treesitter-textobjects.swap").swap_next("@parameter.outer")
end, { desc = "Swap Parameter Inner" })
