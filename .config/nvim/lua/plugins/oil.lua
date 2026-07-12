return {
    "stevearc/oil.nvim",
    dependencies = {
        {
            "nvim-mini/mini.icons",
            opts = {}
        }
    },
    lazy = false,
    opts = {
        delete_to_trash = true,
        view_options = {
            show_hidden = true,
        },
        use_default_keymaps = true,
        keymaps = {
            ["<leader>op"] = "actions.preview",
            ["<leader>oh"] = "actions.toggle_hidden",
            ["<leader>oc"] = "actions.close"
        },
    },
    keys = {
        {
            "<leader>oo", function ()
                if vim.bo.filetype == "oil" then return end
                require("oil").open()
            end
        },
        {
            "<leader>ot", function ()
                require("oil").toggle_float()
            end
        }
    }
}
