(var loaded false)
(vim.api.nvim_create_user_command :NotifyLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :nvim-notify)
                                      (let [notify (require :notify)]
                                        (notify.setup {:render :wrapped-compact
                                                       :stages :static
                                                       :timeout 4000})))))

(set vim.notify (fn [...]
                  (vim.cmd.NotifyLoad)
                  (let [notify (require :notify)]
                    (notify.notify ...))))
