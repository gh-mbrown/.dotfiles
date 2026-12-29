(var servers {:lua {1 :lua_ls}
              :ocaml {1 :ocamllsp}
              :cs {1 :roslyn_ls}
              :zig {1 :zls}
              :python {1 :pyright 2 :ruff}
              :c {1 :clangd}
              :cpp {1 :clangd}
              :ps1 {1 :powershell_es}
              :yaml {1 :azure_pipelines_ls}
              ; :go {1 :gopls}
              :sh {1 :bashls}
              :bash {1 :bashls}
              ; :rust {1 :rust_analyzer}
              :fsharp {1 :fsautocomplete}
              :nu {1 :nushell}
              :fennel {1 :fennel_language_server}})

(vim.api.nvim_create_autocmd :FileType
                             {:callback (fn [args]
                                          (local ft_servers
                                                 (. servers args.match))
                                          (when ft_servers
                                            (tset servers args.match nil)
                                            (vim.schedule (fn []
                                                            (vim.cmd.CompletionLoad)
                                                            (each [_ server (ipairs ft_servers)]
                                                              (vim.lsp.enable server))))))})
