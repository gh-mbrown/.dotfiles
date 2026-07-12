local keys = {
    {
        "<leader>hh", function()
        require("harpoon").ui:toggle_quick_menu(require("harpoon"):list())
    end
    },
    {
        "<leader>ha", function()
        require("harpoon"):list():add()
    end
    }
}

for i = 1, 9 do
    table.insert(keys, {
        "<leader>h" .. i,
        function()
            require("harpoon"):list():select(i)
        end
    })
end

return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = {
        "nvim-lua/plenary.nvim"
    },
    opts = {
        settings = {
            save_on_toggle = true,
        },
    },
    keys = keys,
    cond = not vim.g.vscode
}
