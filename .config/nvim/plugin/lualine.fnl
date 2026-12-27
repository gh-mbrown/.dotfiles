(vim.api.nvim_create_autocmd :UIEnter
                             {:once true
                              :callback (fn []
                                          (vim.defer_fn (fn []
                                                          (vim.cmd.packadd :lualine.nvim)
                                                          (let [lualine (require :lualine)]
                                                            (lualine.setup {:options {:theme :nord}
                                                                            :sections {:lualine_a {1 :mode}
                                                                                       :lualine_b {1 :branch
                                                                                                   2 :diff
                                                                                                   3 :diagnostics}
                                                                                       :lualine_c {1 {1 :filename
                                                                                                      :file_status true
                                                                                                      :path 1}}
                                                                                       :lualine_x {}
                                                                                       :lualine_y {1 :lsp_status}
                                                                                       :lualine_z {1 :location}}})))
                                            1))})
