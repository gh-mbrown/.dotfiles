(var loaded false)
(vim.api.nvim_create_user_command :CmpLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :blink.cmp)
                                      (vim.cmd.packadd :friendly-snippets)
                                      (let [cmp (require :blink.cmp)]
                                        (cmp.setup {:enabled (fn []
                                                               (not (vim.tbl_contains _G.ignore_files
                                                                                      vim.bo.filetype)))
                                                    :cmdline {:enabled true
                                                              :keymap {:preset :inherit
                                                                       :<Tab> {1 :show}
                                                                       :<C-h> {1 :hide}}
                                                              :completion {:ghost_text {:enabled true}}}
                                                    :completion {:keyword {:range :full}
                                                                 :accept {:auto_brackets {:enabled false}}
                                                                 :list {:selection {:preselect true
                                                                                    :auto_insert false}}
                                                                 :menu {:auto_show true
                                                                        :draw {:columns {1 {1 :label
                                                                                            2 :label_description
                                                                                            :gap 1}
                                                                                         2 {1 :kind_icon
                                                                                            2 :kind}}}}
                                                                 :documentation {:auto_show true
                                                                                 :auto_show_delay_ms 0}
                                                                 :ghost_text {:enabled false}}
                                                    :sources {:default {1 :lsp
                                                                        2 :path
                                                                        3 :snippets
                                                                        4 :buffer}}
                                                    :fuzzy {:implementation :lua}
                                                    :snippets {:preset :default}
                                                    :signature {:enabled true}})))))

(vim.api.nvim_create_autocmd {1 :InsertEnter 2 :CmdlineEnter}
                             {:once true :command :CmpLoad})
