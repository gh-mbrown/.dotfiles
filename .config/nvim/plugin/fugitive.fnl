(vim.api.nvim_create_autocmd :FileType
                             {:pattern :gitcommit
                              :callback (fn []
                                          (vim.cmd.startinsert)
                                          (let [buf (vim.api.nvim_get_current_buf)]
                                            (vim.keymap.set :i :<C-c><C-c>
                                                            :<cmd>wq<CR>
                                                            {:desc "Saves and Exits Gitcommit"
                                                             :buf buf})))})

(fn load-fugitive-run-func [name func ?args]
  (vim.api.nvim_create_user_command name
                                    (fn []
                                      (vim.cmd.FugitiveLoad)
                                      (func ?args))))

(var loaded false)
(vim.api.nvim_create_user_command :FugitiveLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :vim-fugitive))))

(load-fugitive-run-func :FugitiveOpen vim.cmd.Git)
(load-fugitive-run-func :FugitiveLog vim.cmd.Git :log)
(load-fugitive-run-func :FugitiveBlame vim.cmd.Git :blame)
(load-fugitive-run-func :FugitiveMergeTool vim.cmd.Git :mergetool)
(load-fugitive-run-func :FugitiveDiffSplit vim.cmd.Gvdiffsplit)
(load-fugitive-run-func :FugitivePull vim.cmd.Git "pull --rebase")
(load-fugitive-run-func :FugitivePush vim.cmd.Git :push)
(vim.keymap.set :n :<leader>gg :<cmd>FugitiveOpen<CR> {:desc "Fugitive Open"})
(vim.keymap.set :n :<leader>gl :<cmd>FugitiveLog<CR> {:desc "Fugitive Log"})
(vim.keymap.set :n :<leader>gB :<cmd>FugitiveBlame<CR> {:desc "Fugitive Blame"})
(vim.keymap.set :n :<leader>gm :<cmd>FugitiveMergeTool<CR>
                {:desc "Fugitive Merge Tool"})

(vim.keymap.set :n :<leader>gd :<cmd>FugitiveDiffSplit<CR>
                {:desc "Fugitive Diff Split"})

(vim.keymap.set :n :<leader>gp :<cmd>FugitivePull<CR> {:desc "Fugitive Pull"})
(vim.keymap.set :n :<leader>gP :<cmd>FugitivePush<CR> {:desc "Fugitive Push"})
