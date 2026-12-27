(var loaded false)
(vim.api.nvim_create_user_command :BufremoveLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :mini.bufremove)
                                      (let [buf (require :mini.bufremove)]
                                        (buf.setup)))))

(fn tab-only-shows [tab buf]
  (-> (vim.iter (vim.api.nvim_tabpage_list_wins tab))
      (: :filter
         (fn [win]
           (= (. (vim.api.nvim_win_get_config win) :relative) "")))
      (: :all (fn [win]
                (= (vim.api.nvim_win_get_buf win) buf)))))

(fn close-tabs-showing [buf]
  (each [_ tab (ipairs (vim.api.nvim_list_tabpages))
         &until (= (length (vim.api.nvim_list_tabpages)) 1)]
    (when (tab-only-shows tab buf)
      (vim.cmd.tabclose (vim.api.nvim_tabpage_get_number tab)))))

(fn load-bufremove-run-func [name func opts]
  (vim.api.nvim_create_user_command name
                                    (fn [cmd]
                                      (vim.cmd.BufremoveLoad)
                                      (let [buf (or (tonumber cmd.args)
                                                    (vim.api.nvim_get_current_buf))]
                                        (close-tabs-showing buf)
                                        (when (vim.api.nvim_buf_is_valid buf)
                                          (let [remove (require :mini.bufremove)
                                                terminal? (= (. vim.bo buf
                                                                :filetype)
                                                             :terminal)]
                                            ((. remove func) buf terminal?)))))
                                    opts))

(load-bufremove-run-func :BufremoveDelete :delete {:nargs :?})
(load-bufremove-run-func :BufremoveWipeout :wipeout {:nargs :?})
(vim.api.nvim_create_user_command :BufremoveHide
                                  (fn []
                                    (vim.cmd.BufremoveLoad)
                                    (if (and (> (length (vim.api.nvim_list_tabpages))
                                                1)
                                             (tab-only-shows 0
                                                             (vim.api.nvim_get_current_buf)))
                                        (vim.cmd.tabclose)
                                        (do
                                          (let [bufremove (require :mini.bufremove)]
                                            (bufremove.unshow_in_window))))))

(vim.keymap.set :n :<leader>bd :<cmd>BufremoveDelete<CR>
                {:desc "Delete current buffer"})

(vim.keymap.set :n :<leader>bw :<cmd>BufremoveWipeout<CR>
                {:desc "Wipeout current buffer"})

(vim.keymap.set :n :<leader>bp :<cmd>BufremoveHide {:desc "HideCurrentBuffer"})
