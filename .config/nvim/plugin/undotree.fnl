(fn load-undotree-run-func [name func]
  (vim.api.nvim_create_user_command name
                                    (fn []
                                      (vim.cmd.UndotreeLoad)
                                      (let [undotree (require :undotree)]
                                        ((. undotree func))))))

(var loaded false)
(vim.api.nvim_create_user_command :UndotreeLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (set vim.o.undofile true)
                                      (set vim.o.undodir
                                           (.. (vim.fn.stdpath :data) :/undo))
                                      (vim.cmd.packadd :undotree)
                                      (let [undotree (require :undotree)]
                                        (undotree.setup {:float_diff true
                                                         :layout :left_bottom
                                                         :position :left
                                                         :window {:width 0.1
                                                                  :border :bold}
                                                         :keymaps {:move_next :j
                                                                   :move_prev :k
                                                                   :move2parent :gj
                                                                   :move_change_next :J
                                                                   :move_change_prev :K
                                                                   :action_enter :<CR>
                                                                   :enter_diffbuf :p
                                                                   :quit :<esc>
                                                                   :update_undotree_view :S}})))))

(load-undotree-run-func :UndotreeToggle :toggle)
(vim.keymap.set :n :<leader>uu :<cmd>UndotreeToggle<CR>
                {:desc "Toggle Undotree"})
