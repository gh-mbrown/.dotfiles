{:cmd {1 :roslyn-language-server
       2 :--stdio
       3 :--logLevel=Information
       4 (string.format :--extensionLogDirectory=%s/.cache/nvim/roslyn-logs
                        (vim.fn.expand (or (os.getenv :HOME) :/home/mbrown)))}
 :filetypes {1 :cs 2 :cshtml 3 :razor}
 :root_markers {1 :*.sln 2 :*.csproj 3 :.git}
 :handlers {:window/showMessage (fn [err result ctx config]
                                  (when (not (and result result.message
                                                  (result.message:find "same key")))
                                    ((. vim.lsp.handlers :window/showMessage) err
                                                                              result
                                                                              ctx
                                                                              config)))}}
