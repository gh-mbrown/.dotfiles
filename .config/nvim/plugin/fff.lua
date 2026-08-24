vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "fff" and (kind == "install" or kind == "update") then
            if not ev.data.active then vim.cmd.packadd("fff") end
            require("fff.download").download_or_build_binary()
        end
    end
})

vim.pack.add({
        { src = _G.git_root .. "dmtrKovalenko/fff" },
    },
    {
        confirm = false,
        load = function() end
    })

local loaded = false
local function load_fff()
    if loaded then return end
    loaded = true

    vim.cmd.packadd("fff")
    require("fff").setup({
        lazy_sync = true,
        git = {
            status_text_color = true,
        },
        debug = {
            enabled = true,
            show_file_info = {
                file_info = true,
                score_breakdown = false,
            }
        },
        layout = {
            show_scrollbar = false,
            prompt_position = "top",
        },
    })
end

vim.keymap.set("n", "<leader>pf", function()
    load_fff()
    require("fff").find_files()
end)
vim.keymap.set("n", "<leader>/", function()
    load_fff()
    require("fff").live_grep()
end)
vim.keymap.set({ "x", "n" }, "<leader>pw", function()
    load_fff()
    require("fff").live_grep_under_cursor()
end)
