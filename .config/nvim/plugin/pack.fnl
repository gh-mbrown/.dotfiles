(fn run-pack-func [name func]
  (vim.api.nvim_create_user_command name
                                    (fn []
                                      (let [pack (require :pack)]
                                        ((. pack func))))))

(run-pack-func :UpdatePlugins :update-plugins)
(run-pack-func :CleanPlugins :clean-plugins)
(run-pack-func :ListPlugins :list-plugins)
(vim.keymap.set :n :<leader>xu :<cmd>UpdatePlugins<CR> {:desc "Update Plugins"})
(vim.keymap.set :n :<leader>xc :<cmd>CleanPlugins<CR> {:desc "Clean Plugins"})
(vim.keymap.set :n :<leader>xl :<cmd>ListPlugins<CR> {:desc "List Plugins"})
