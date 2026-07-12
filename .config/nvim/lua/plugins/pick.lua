local height = math.floor(0.618 * vim.o.lines)
local width = math.floor(0.618 * vim.o.columns)
return {
    "nvim-mini/mini.pick",
    version = "*",
    dependencies = {
        {
            "nvim-mini/mini.icons",
            opts = {}
        },
        {
            "nvim-mini/mini.extra",
            version = "*"
        }
    },
    opts = {
        window = {
            config = {
                anchor = "NW",
                height = height,
                width = width,
                row = math.floor(0.5 * (vim.o.lines - height)),
                col = math.floor(0.5 * (vim.o.columns - width))
            }
        }
    },
    keys = {
        {
            "<leader>pf", function()
            require("mini.pick").builtin.files({ tool = "git" })
        end
        },
        {
            "<leader>ff", function()
            require("mini.pick").builtin.files({ tool = "rg" })
        end
        },
        {
            "<leader>ph", function()
            require("mini.pick").builtin.help()
        end
        },
        {
            "<leader>pb", function()
            require("mini.pick").builtin.buffers()
        end
        },
        {
            "<leader>/", function()
            require("mini.pick").builtin.grep_live()
        end
        },
        {
            "<leader>pt", function()
            require("mini.extra").pickers.treesitter()
        end
        },
        {
            "<leader>gb", function()
            require("mini.extra").pickers.git_branches()
        end
        }
    },
    cond = not vim.g.vscode
}
