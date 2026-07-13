vim.pack.add({
        { src = GIT_ROOT .. "mbbill/undotree" }
    },
    {
        confirm = false,
        load = function () end
    })

vim.g.undotree_DiffCommand = vim.fn.has("win32") == 1 and "FC" or "diff"
vim.g.undotree_SetFocusWhenToggle = 1
vim.g.undotree_WindowLayout = 2
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("data") .. "/undo"

local loaded = false
vim.keymap.set("n", "<leader>ut", function()
    if not loaded then
        loaded = true
        vim.cmd.packadd("undotree")
    end
    vim.cmd.UndotreeToggle()
end)
