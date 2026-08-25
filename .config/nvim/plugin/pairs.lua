vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "blink.pairs" and (kind == "install" or kind == "update") then
            if not ev.data.active then
                vim.cmd.packadd("blink.pairs")
                vim.cmd.packadd("blink.lib")
            end
            require("blink.pairs").download():pwait(60000)
        end
    end
})

vim.pack.add({
    { src = _G.git_root .. "saghen/blink.lib" },
    { src = _G.git_root .. "saghen/blink.pairs", version = vim.version.range("*") },
}, {
    confirm = false,
    load = function() end,
})

vim.api.nvim_create_autocmd("InsertEnter", {
    once = true,
    callback = function()
        vim.cmd.packadd("blink.pairs")
        vim.cmd.packadd("blink.lib")

        require("blink.pairs").setup({
            highlights = {
                groups = {
                    "BlinkPairsRed",
                    "BlinkPairsYellow",
                    "BlinkPairsBlue",
                    "BlinkPairsOrange",
                    "BlinkPairsGreen",
                    "BlinkPairsPurple",
                    "BlinkPairsCyan",
                },
            },
            mappings = {
                disabled_filetypes = { "fff_input", }
            }
        })
    end
})
