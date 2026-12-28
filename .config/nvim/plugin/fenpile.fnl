(vim.api.nvim_create_autocmd :BufWritePost
                             {:group (vim.api.nvim_create_augroup :fenpile)
                              :pattern {1 :*.fnl 2 :*.fnlm}
                              :callback (fn [ev]
                                          (let [fenpile (require :fenpile)]
                                            (fenpile.on_save ev.match)))})

(vim.api.nvim_create_autocmd :User
                             {:pattern :MiniFileActionDelete
                              :callback (fn [args]
                                          (vim.notify (.. "Deleted: "
                                                          args.data.from)))})

(vim.api.nvim_create_user_command :Fenpile
                                  (fn [cmd]
                                    (let [paths (if (> (length cmd.fargs) 0)
                                                    cmd.fargs
                                                    [(vim.api.nvim_buf_get_name 0)])]
                                      (each [_ path (ipairs paths)]
                                        (let [fenpile (require :fenpile)
                                              out (fenpile.compile (vim.fn.expand path)
                                                                   {:force cmd.bang})]
                                          (if out
                                              (vim.notify (.. "fenpile: wrote "
                                                              (vim.fn.fnamemodify out
                                                                                  ":~"))))))))
                                  {:nargs :*
                                   :bang true
                                   :complete :file
                                   :desc "Compile Fennel files (! overwritews foreign output)"})

(vim.api.nvim_create_user_command :FenpileAll
                                  (fn [cmd]
                                    (let [fenpile (require :fenpile)
                                          (compiled failed) (fenpile.compile_all {:force cmd.bang})]
                                      (vim.notify (string.format "fenpile: %d compiled, %d failed"
                                                                 compiled failed))))
                                  {:bang true
                                   :desc "Compile stale Fennel files in the config (! compiles all)"})

(vim.api.nvim_create_user_command :FenOpen
                                  (fn []
                                    (let [fenpile (require :fenpile)
                                          out (fenpile.output_path (vim.api.nvim_buf_get_name 0))]
                                      (if (vim.uv.fs_stat out)
                                          (vim.cmd.vsplit (vim.fn.fnameescape out))
                                          (vim.notify (.. "fenpile: not compiled yet: "
                                                          out)
                                                      vim.log.levels.WARN))))
                                  {:desc "Open the Lua complied from this Fennel file"})

(vim.api.nvim_create_user_command :FenClean
                                  (fn []
                                    (let [fenpile (require :fenpile)
                                          removed (fenpile.clean)]
                                      (vim.notify (string.format "fenpile: removed %d orphaned file(s)\n%s"
                                                                 (length removed)
                                                                 (table.concat removed
                                                                               "\n")))))
                                  {:desc "Delete compiled Lua whose Fennel source is gone"})

(vim.keymap.set :n :<leader>lc :<cmd>Fenpile<CR>
                {:desc "Compile current Fennel file"})

(vim.keymap.set :n :<leader>la :<cmd>FenpileAll<CR>
                {:desc "Compile all Fennel files"})

(vim.keymap.set :n :<leader>lo :<cmd>FenOpen<CR> {:desc "Open Fennel file"})
(vim.keymap.set :n :<leader>lx :<cmd>FenClean<CR> {:desc "Clean Fennel files"})
