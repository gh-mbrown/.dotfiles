(var loaded false)
(vim.api.nvim_create_user_command :OilLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :oil.nvim)
                                      (vim.cmd.IconsLoad)
                                      (let [oil (require :oil)]
                                        (oil.setup {:default_file_explorer false
                                                    :columns {1 :icon}
                                                    :delete_to_trash true
                                                    :keymaps {:g? {1 :actions.show_help
                                                                   :mode :n}
                                                              :<CR> :actions.select
                                                              :<leader>fv {1 :actions.select
                                                                           :opts {:vertical true}}
                                                              :<leader>fs {1 :actions.select
                                                                           :opts {:horizontal true}}
                                                              :<leader>ft {1 :actions.select
                                                                           :opts {:tab true}}
                                                              :<leader>fp :actions.preview
                                                              :<leader>fx {1 :actions.close
                                                                           :mode :n}
                                                              :<leader>fr :actions.refresh
                                                              :- {1 :actions.parent
                                                                  :mode :n}
                                                              :_ {1 :actions.open_cwd
                                                                  :mode :n}
                                                              "`" {1 :actions.cd
                                                                   :mode :n}
                                                              "g~" {1 :actions.cd
                                                                    :opts {:scope :tab}
                                                                    :mode :n}
                                                              :gs {1 :actions.change_sort
                                                                   :mode :n}
                                                              :gx :actions.open_external
                                                              :g. {1 :actions.toggle_hidden
                                                                   :mode :n}
                                                              :g\\ {1 :actions.toggle_trash
                                                                    :mode :n}}
                                                    :use_default_keymaps false
                                                    :view_options {:show_hidden true}})))))

(vim.api.nvim_create_user_command :OilOpen
                                  (fn [cmd]
                                    (let [file (if (not= cmd.args "")
                                                   cmd.args
                                                   (vim.api.nvim_buf_get_name 0))
                                          dirname (if (= (vim.fn.isdirectory file)
                                                         1)
                                                      file
                                                      (vim.fs.dirname file))]
                                      (vim.cmd.OilLoad)
                                      (let [oil (require :oil)]
                                        (oil.open dirname))))
                                  {:nargs :?})

(vim.api.nvim_create_user_command :OilCWD
                                  (fn []
                                    (vim.cmd.OilOpen (vim.fn.getcwd))))

(vim.api.nvim_create_user_command :OilDelete
                                  (fn []
                                    (let [bufnr (vim.api.nvim_get_current_buf)
                                          name (vim.api.nvim_buf_get_name bufnr)]
                                      (vim.cmd.OilOpen name)
                                      (vim.cmd.BufremoveDelete bufnr))))

(vim.keymap.set :n :<leader>ff :<cmd>OilOpen<CR> {:desc "Opens Oil Explorer"})
(vim.keymap.set :n :<leader>fc :<cmd>OilCWD<CR> {:desc "Opens Oil Exploer CWD"})
(vim.keymap.set :n :<leader>fd :<cmd>OilDelete<CR>
                {:desc "Delete Previous Buffer Open Oil"})

(vim.api.nvim_create_autocmd :FileType
                             {:pattern :directory
                              :callback (fn [ev]
                                          (vim.schedule (fn []
                                                          (vim.cmd.OilOpen ev.file))))})
