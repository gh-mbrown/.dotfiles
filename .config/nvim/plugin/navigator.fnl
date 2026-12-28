(fn load-navigator-run-func [func]
  (fn []
    (vim.cmd.NavigatorLoad)
    (let [nav (require :Navigator)]
      ((. nav func)))))

(var loaded false)
(vim.api.nvim_create_user_command :NavigatorLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :Navigator.nvim)
                                      (let [nav (require :Navigator)]
                                        (nav.setup)))))

(vim.keymap.set {1 :n 2 :t} :<M-h> (load-navigator-run-func :left)
                {:desc "Move Left"})

(vim.keymap.set {1 :n 2 :t} :<M-j> (load-navigator-run-func :down)
                {:desc "Move Down"})

(vim.keymap.set {1 :n 2 :t} :<M-k> (load-navigator-run-func :up)
                {:desc "Move Up"})

(vim.keymap.set {1 :n 2 :t} :<M-l> (load-navigator-run-func :right)
                {:desc "Move Right"})
