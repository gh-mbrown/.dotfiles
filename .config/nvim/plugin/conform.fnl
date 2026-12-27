(local formatters-by-ft
       {:lua {1 :stylua :lsp_format :fallback}
        :zig {1 :zigfmt :lsp_format :fallback}
        :ocaml {1 :ocamlformat :lsp_format :fallback}
        ; :cs {1 "dotnet format" :lsp_format :fallback}
        :go {1 :gofmt :lsp_format :fallback}
        :fennel {1 :fnlfmt :lsp_format :fallback}})

(var loaded false)

(vim.api.nvim_create_user_command :ConformLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :conform.nvim)
                                      (let [conform (require :conform)]
                                        (conform.setup {:formatters_by_ft formatters-by-ft})))))

(vim.api.nvim_create_autocmd :BufWritePre
                             {:pattern :*
                              :callback (fn [args]
                                          (when (. formatters-by-ft
                                                   (. vim.bo args.buf :filetype))
                                            (vim.cmd.ConformLoad)
                                            (let [conform (require "conform")]
                                              (conform.format {:bufner args.buf})))
                                          nil)})
