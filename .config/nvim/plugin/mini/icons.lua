vim.pack.add({
    { src = _G.git_root .. "nvim-mini/mini.icons" },
}, {
    confirm = false,
    load = function() end,
})

local loaded = false
vim.api.nvim_create_user_command("IconsLoad", function()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("mini.icons")
    require("mini.icons").setup()
end, {})
