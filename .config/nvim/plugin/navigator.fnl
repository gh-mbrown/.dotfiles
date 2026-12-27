(fn load-navigator-run-func [name func]
  (vim.api.nvim_create_user_command name
                                    (fn []
                                      (vim.cmd.NavigatorLoad)
                                      (func))))

(var loaded false)
(vim.api.nvim_create_user_command :NavigatorLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :Navigator.nvim)
                                      (let [nav (require :Navigator)]
                                        (nav.setup)))))

(load-navigator-run-func :NavLeft vim.cmd.NavigatorLeft)
(load-navigator-run-func :NavRight vim.cmd.NavigatorRight)
(load-navigator-run-func :NavUp vim.cmd.NavigatorUp)
(load-navigator-run-func :NavDown vim.cmd.NavigatorDown)

(vim.keymap.set {1 :n 2 :t} :<M-h> :<cmd>NavLeft<CR> {:desc "Move Left"})
(vim.keymap.set {1 :n 2 :t} :<M-j> :<cmd>NavDown<CR> {:desc "Move Down"})
(vim.keymap.set {1 :n 2 :t} :<M-k> :<cmd>NavUp<CR> {:desc "Move Up"})
(vim.keymap.set {1 :n 2 :t} :<M-l> :<cmd>NavRight<CR> {:desc "Move Right"})
