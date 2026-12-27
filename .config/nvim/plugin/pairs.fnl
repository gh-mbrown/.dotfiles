(var loaded false)
(vim.api.nvim_create_user_command :PairsLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :nvim-autopairs)
                                      (let [pairs (require :nvim-autopairs)]
                                        (pairs.setup)))))

(vim.api.nvim_create_autocmd :InsertEnter {:once true :command :PairsLoad})
