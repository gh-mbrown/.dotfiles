vim.pack.add({
    { src = _G.git_root .. "folke/which-key.nvim" },
}, {
    confirm = false,
})

local which_key = require("which-key")
which_key.setup({
    delay = 0
})
which_key.add({
    { "<leader>g", group = "Fugitive" },
    { "<leader>e", group = "Hop" },
    { "<leader>o", group = "Oil" },
    { "<leader>x", group = "Pack" },
    { "<leader>t", group = "Treesitter" },
    { "<leader>u", group = "Undotree" },
    { "<leader>b", group = "Buffer" },
    { "<leader>n", group = "Notify" },
    { "<leader>p", group = "Pick" },
    { "<leader>w", group = "Window" },
    { "<leader>r", group = "Restart" },
    { "<leader>i", group = "Inspect" },
    { "<leader>c", group = "Code" },
})
