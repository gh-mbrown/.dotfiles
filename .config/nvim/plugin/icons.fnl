(var loaded false)
(vim.api.nvim_create_user_command :IconsLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :nvim-web-devicons)
                                      (let [icons (require :nvim-web-devicons)]
                                        (icons.setup)))))
