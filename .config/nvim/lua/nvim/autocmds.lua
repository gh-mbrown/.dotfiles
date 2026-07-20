vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
    pattern = "term://*",
    callback = function()
        vim.cmd.startinsert()
    end
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { buffer = args.buf }
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })

        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        if client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, args.buf, {
                autotrigger = true,
            })
        end
    end
})

vim.api.nvim_create_autocmd("LspAttach", {
    once = true,
    callback = function()
        vim.diagnostic.config({
            virtual_text = {
                spacing = 4,
                source = "if_many",
                prefix = "●",
            },
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "✘",
                    [vim.diagnostic.severity.WARN] = "▲",
                    [vim.diagnostic.severity.INFO] = "⚠",
                    [vim.diagnostic.severity.HINT] = "⚡",
                },
            },
            underline = true,
            update_in_insert = false,
            severity_sort = true,
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
            },
        })
    end
})

vim.api.nvim_create_autocmd("CmdlineChanged", {
    callback = function()
        if vim.fn.wildmenumode() == 0 then
            vim.fn.wildtrigger()
        end
    end
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = ".fish_profile",
    command = "setfiletype fish"
})

vim.api.nvim_create_autocmd("UIEnter", {
    callback = function()
        local elapsed_ms = (vim.loop.hrtime() - _G.start_hrtime) / 1e6
        vim.notify(("Time to start: %.2fms"):format(elapsed_ms))
    end
})
