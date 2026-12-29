{:cmd [:nu :--lsp]
 :filetypes [:nu]
 :root_dir (fn [bufnr on_dir]
             (on_dir (or (vim.fs.root bufnr [:.git])
                         (vim.fs.dirname (vim.api.nvim_buf_get_name bufnr)))))}
