(vim.api.nvim_create_autocmd :ColorSchemePre
                             {:once true
                              :pattern :nord
                              :callback (fn []
                                          (vim.cmd.packadd :nord)
                                          (set vim.g.nord_uniform_diff_background
                                               1))})

(vim.api.nvim_create_autocmd :ColorScheme
                             {:pattern :nord
                              :callback (fn []
                                          (vim.api.nvim_set_hl 0 :CursorLine
                                                               {:bg :none}))})
