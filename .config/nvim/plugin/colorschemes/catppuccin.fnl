(vim.api.nvim_create_autocmd :ColorSchemePre
                             {:once true
                              :pattern :catppuccin-nvim
                              :callback (fn []
                                          (vim.cmd.packadd :catppuccin)
                                          (let [cat (require :catppuccin)]
                                            (cat.setup {:flavour :mocha
                                                        :no_italic true
                                                        :custom_highlights (fn [colors]
                                                                             {:CursorLine {:bg colors.none}})
                                                        :auto_integrations false
                                                        :integrations {:blink_cmp {:style :bordered}
                                                                       :hop true
                                                                       :mini {:enabled true}
                                                                       :telescope {:enabled true}
                                                                       :noice true
                                                                       :notify true
                                                                       :neogit true
                                                                       :diffview true}})))})
