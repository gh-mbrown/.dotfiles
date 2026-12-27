(var loaded false)
(vim.api.nvim_create_user_command :NoiceLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.NotifyLoad)
                                      (vim.cmd.packadd :nui.nvim)
                                      (vim.cmd.packadd :noice.nvim)
                                      (let [noice (require :noice)]
                                        (noice.setup {:routes {1 {:filter {:event :msg_show
                                                                           :find "^%d+ fewer lines$"}
                                                                  :opts {:skip true}}
                                                               2 {:filter {:event :msg_show
                                                                           :find "^%d+ lines yanked$"}
                                                                  :opts {:skip true}}
                                                               3 {:filter {:event :msg_show
                                                                           :find "^%d+ lines yanked into \"+"}
                                                                  :opts {:skip true}}}
                                                      :presets {:lsp_doc_border true}}))
                                      (when (= vim.v.vim_did_enter 1)
                                        (vim.wait 200
                                                  (let [config (require :noice.config)]
                                                    config.is_running)
                                                  1)))))

(vim.api.nvim_create_autocmd :CmdlineEnter {:once true :command :NoiceLoad})
