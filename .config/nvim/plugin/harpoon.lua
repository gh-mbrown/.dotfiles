vim.pack.add({
        { src = _G.git_root .. "ThePrimeagen/harpoon", version = "harpoon2", },
        { src = _G.git_root .. "nvim-lua/plenary.nvim" },
    },
    {
        confirm = false,
        load = function() end,
    })

local loaded = false
local function load_harpoon()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("harpoon")
    vim.cmd.packadd("plenary.nvim")

    local harpoon = require("harpoon")
    local harpoon_ext = require("harpoon.extensions")
    harpoon:setup({
        settings = {
            save_on_toggle = true,
            sync_on_ui_close = true,
        }
    })

    harpoon:extend(harpoon_ext.builtins.highlight_current_file())
    harpoon:extend(harpoon_ext.builtins.navigate_with_number())
end

vim.keymap.set("n", "<leader>ha", function()
    load_harpoon()
    require("harpoon"):list():add()
end)

vim.keymap.set("n", "<leader>hh", function()
    load_harpoon()
    local harpoon = require("harpoon")
    harpoon.ui:toggle_quick_menu(harpoon:list())
end)

for i = 1, 9 do
    vim.keymap.set("n", "<leader>" .. i, function()
        load_harpoon()
        require("harpoon"):list():select(i)
    end)
end
