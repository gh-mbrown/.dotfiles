return {
    "mbbill/undotree",
    event = "VeryLazy",
    config = function()
        vim.g.undotree_DiffCommand = vim.fn.has("win32") == 1 and "FC" or "diff"
        vim.g.undotree_SetFocusWhenToggle = 1
        vim.g.undotree_WindowLayout = 2
        vim.opt.undofile = true
        vim.opt.undodir = vim.fn.stdpath("data") .. "/undo"
    end,
    keys = {
        {
            "<leader>ut", vim.cmd.UndotreeToggle
        }
    },
    cond = not vim.g.vscode
}
