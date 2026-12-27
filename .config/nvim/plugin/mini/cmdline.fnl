(var loaded false)
(vim.api.nvim_create_user_command :CmdlineLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :mini.cmdline)
                                      (let [cmd (require :mini.cmdline)]
                                        (cmd.setup {:autocomplete {:enable false}})))))

(vim.api.nvim_create_user_command :CmdlineOpen
                                  (fn []
                                    (vim.cmd.CmdlineLoad)
                                    (pcall vim.keymap.del {1 :n 2 :x} ::)
                                    (vim.api.nvim_feedkeys :: :ni false)))

(vim.keymap.set {1 :n 2 :x} :: :<cmd>CmdlineOpen<CR> {:desc "Open Cmdline"})
