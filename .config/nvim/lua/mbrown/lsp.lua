vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { buffer = args.buf }
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>dd", vim.diagnostic.setqflist, opts)
        vim.keymap.set("n", "J", vim.diagnostic.open_float, {
            desc = "Hover Diagnostic Info",
            buffer = args.buf,
        })
        vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })

        local success, blink = pcall(require, "blink.cmp")
        if success then
            local cap = vim.lsp.protocol.make_client_capabilities()
            cap = vim.tbl_deep_extend("force", cap, blink.get_lsp_capabilities({}, false))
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
