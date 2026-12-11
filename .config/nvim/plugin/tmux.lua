require("utils.pack").add({
	{ src = _G.git_root .. "christoomey/vim-tmux-navigator" },
})

-- The plugin's own terminal mappings are written for Vim and don't work in Neovim
vim.g.tmux_navigator_no_mappings = 1

local loaded = false
local function navigate(direction)
	return function()
		if not loaded then
			loaded = true
			vim.cmd.packadd("vim-tmux-navigator")
		end
		vim.cmd("TmuxNavigate" .. direction)
	end
end

for lhs, direction in pairs({ ["<C-h>"] = "Left", ["<C-j>"] = "Down", ["<C-k>"] = "Up", ["<C-l>"] = "Right" }) do
	vim.keymap.set({ "n", "t" }, lhs, navigate(direction), { desc = "Navigate " .. direction })
end
-- Not mapped in terminals, so <C-\><C-n> keeps working there
vim.keymap.set("n", "<C-\\>", navigate("Previous"), { desc = "Navigate Previous" })
