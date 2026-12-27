(vim.api.nvim_create_autocmd :PackChanged
                             {:callback (fn [ev]
                                          (local name ev.data.spec.name)
                                          (local kind ev.data.kind)
                                          (when (and (= name :nvim-treesitter)
                                                     (or (= kind :install)
                                                         (= kind :update)))
                                            (when (not ev.data.active)
                                              (vim.cmd.packadd :nvim-treesitter))
                                            (vim.cmd.TSUpdate)))})

(local remaps {:cs :c_sharp :jsonc :json :sh :bash :help :vimdoc})
(var checked {})
(var ignored {})
(each [_ ft (ipairs _G.ignore_files)]
  (tset ignored ft true))

(fn start-treesitter [buf lang]
  (if (. vim.treesitter.highlighter.active buf) true
      (= lang nil) false
      (let [(ok added) (pcall vim.treesitter.language.add lang)]
        (and ok added (pcall vim.treesitter.start buf lang)))))

(var loaded false)
(vim.api.nvim_create_user_command :TreesitterLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :nvim-treesitter)))
                                  {})

(vim.api.nvim_create_user_command :NewTreesitter
                                  (fn []
                                    (let [buf (vim.api.nvim_get_current_buf)
                                          ft (. vim.bo buf :filetype)
                                          lang (or (. remaps ft)
                                                   (vim.treesitter.language.get_lang ft)
                                                   ft)]
                                      (when (not (or (start-treesitter buf lang)
                                                     (. checked ft)))
                                        (tset checked ft true)
                                        (vim.schedule (fn []
                                                        (when (vim.api.nvim_buf_is_valid buf)
                                                          (vim.cmd.TreesitterLoad)
                                                          (when (not (start-treesitter buf
                                                                                       lang))
                                                            (let [ts (require :nvim-treesitter)]
                                                              (if (and (not (vim.tbl_contains (ts.get_installed)
                                                                                              lang))
                                                                       (vim.tbl_contains (ts.get_available)
                                                                                         lang))
                                                                  ;; install is async, so start once it finishes
                                                                  (: (ts.install [lang])
                                                                     :await
                                                                     (fn []
                                                                       (vim.schedule (fn []
                                                                                       (when (vim.api.nvim_buf_is_valid buf)
                                                                                         (start-treesitter buf
                                                                                                           lang))))))
                                                                  (vim.api.nvim_buf_call buf
                                                                                         (fn []
                                                                                           (pcall vim.treesitter.start))))))))))))
                                  {})

(vim.api.nvim_create_autocmd :FileType
                             {:pattern :*
                              :callback (fn [ev]
                                          (when (not (. ignored ev.match))
                                            (vim.cmd.NewTreesitter))
                                          nil)})

(vim.api.nvim_create_user_command :TreesitterList
                                  (fn []
                                    (vim.cmd.TreesitterLoad)
                                    (let [buffer (require :buffer)
                                          ts (require :nvim-treesitter)]
                                      (buffer.list_to_buffer (ts.get_installed))))
                                  {})

(vim.keymap.set :n :<leader>sl :<cmd>TreesitterList<CR>
                {:desc "List Installed Treesitter"})

(vim.keymap.set :n :<leader>su :<cmd>TSUpdate<CR> {:desc "Update Treesitter"})
(vim.keymap.set :n :<leader>st :<cmd>InspectTree<CR>
                {:desc "Inspect Treesitter Tree"})

(vim.keymap.set :n :<leader>se :<cmd>EditQuery<CR>
                {:desc "Edit Treesitter Query"})
