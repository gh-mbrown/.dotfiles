vim.pack.add({
        { src = _G.git_root .. "christoomey/vim-tmux-navigator" },
    },
    {
        confirm = false,
        load = function() end,
    })

local loaded = false
local function lazy_nav(lhs)
    return function()
        if loaded then return end
        loaded = true
        vim.keymap.del("n", lhs)
        vim.cmd.packadd("vim-tmux-navigator")
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(lhs, true, false, true), "m", false)
    end
end

for _, lhs in ipairs({ "<C-h>", "<C-j>", "<C-k>", "<C-l>", "<C-\\>" }) do
    vim.keymap.set("n", lhs, lazy_nav(lhs))
end
