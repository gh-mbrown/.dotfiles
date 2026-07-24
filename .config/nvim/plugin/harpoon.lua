vim.pack.add({
        { src = _G.git_root .. "ThePrimeagen/harpoon", version = "harpoon2" },
        { src = _G.git_root .. "nvim-lua/plenary.nvim" },
    },
    {
        confirm = false,
        load = function() end,
    })

local loaded = false
local function harpoon_load()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("harpoon")
    vim.cmd.packadd("plenary.nvim")

    local harpoon = require("harpoon")
    local ext = require("harpoon.extensions")
    harpoon.setup({
        settings = {
            save_on_toggle = true,
        }
    })

    harpoon:extend(ext.builtins.highlight_current_file())
    harpoon:extend(ext.builtins.navigate_with_number())
end

vim.keymap.set("n", "<leader>hh", function()
    harpoon_load()
    require("harpoon").ui:toggle_quick_menu(require("harpoon"):list())
end)
vim.keymap.set("n", "<leader>ha", function()
    harpoon_load()
    require("harpoon"):list():add()
end)
for i = 1, 9 do
    vim.keymap.set("n", "<leader>h" .. i, function()
        harpoon_load()
        require("harpoon"):list():select(i)
    end)
end
