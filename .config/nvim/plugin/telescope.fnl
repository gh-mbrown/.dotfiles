(local original vim.ui.select)
(fn select [...]
  (if (= vim.ui.select select)
      (set vim.ui.select original))
  (vim.cmd.TelescopeLoad)
  (vim.ui.select ...))

(set vim.ui.select select)

(var loaded false)
(vim.api.nvim_create_user_command :TelescopeLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :telescope.nvim)
                                      (vim.cmd.packadd :plenary.nvim)
                                      (vim.cmd.packadd :telescope-fzy-native.nvim)
                                      (vim.cmd.packadd :telescope-ui-select.nvim)
                                      (let [telescope (require :telescope)]
                                        (telescope.setup {:defaults {:layout_strategy :flex
                                                                     :sorting_strategy :ascending
                                                                     :layout_config {:horizontal {:prompt_position :top}
                                                                                     :vertical {:prompt_position :top}}
                                                                     :path_display {1 :filename_first}
                                                                     :mappings {:i {:<esc> :close
                                                                                    :<C-h> :which_key}}}
                                                          :extensions {:fzy_native {:override_generic_sorter false
                                                                                    :override_file_sorter true}}})
                                        (telescope.load_extension :fzy_native)
                                        (telescope.load_extension :ui-select)
                                        (if (pcall require :noice)
                                            (telescope.load_extension :noice))))))

(fn load-telescope-run-func [name func opts mod]
  (let [opts (or opts {})
        mod (or mod :telescope.builtin)]
    (vim.api.nvim_create_user_command name
                                      (fn [_]
                                        (vim.cmd.TelescopeLoad)
                                        (vim.cmd.IconsLoad)
                                        (let [m (require mod)]
                                          ((. m func) opts))))))

(load-telescope-run-func :TelescopeFiles :find_files)
(load-telescope-run-func :TelescopeGitFiles :git_files)
(load-telescope-run-func :TelescopeGrep :live_grep)
(load-telescope-run-func :TelescopeHelp :help_tags)
(load-telescope-run-func :TelescopeBuffers :buffers
                         {:ignore_current_buffer true})

(load-telescope-run-func :TelescopeKeymaps :keymaps)
(load-telescope-run-func :TelescopeReferences :lsp_references)
(load-telescope-run-func :TelescopeDocumentSymbols :lsp_document_symbols)
(load-telescope-run-func :TelescopeWorkspaceSymbols :lsp_workspace_symbols)
(load-telescope-run-func :TelescopeDiagnostics :diagnostics)
(load-telescope-run-func :TelescopeImplementations :lsp_implementations)
(load-telescope-run-func :TelescopeDefinitions :lsp_definitions)
(load-telescope-run-func :TelescopeTypeDefinitions :lsp_type_definitions)
(load-telescope-run-func :TelescopeGitBranches :git_branches)
(load-telescope-run-func :TelescopeGitStash :git_stash)
(load-telescope-run-func :TelescopeTreesitter :treesitter)
(vim.api.nvim_create_user_command :TelescopeNoice
                                  (fn []
                                    (if (pcall require :noice)
                                        (do
                                          (vim.cmd.NoiceLoad)
                                          (vim.cmd.TelescopeLoad)
                                          (vim.cmd.Telescope :noice))
                                        (vim.notify "Noice is not available"
                                                    vim.log.levels.WARN))))

(vim.api.nvim_create_user_command :TelescopeNotify
                                  (fn []
                                    (if (pcall require :notify)
                                        (do
                                          (vim.cmd.NotifyLoad)
                                          (vim.cmd.TelescopeLoad)
                                          (vim.cmd.Telescope :notify))
                                        (vim.notify "Notify is not available"
                                                    vim.log.levels.WARN))))

(vim.keymap.set :n :<leader>pf :<cmd>TelescopeFiles<CR>
                {:desc "Telescope Find Files"})

(vim.keymap.set :n :<leader>pp :<cmd>TelescopeGitFiles<CR>
                {:desc "Telescope Git Files"})

(vim.keymap.set :n :<leader>pg :<cmd>TelescopeGrep<CR> {:desc "Telescope Grep"})
(vim.keymap.set :n :<leader>ph :<cmd>TelescopeHelp<CR> {:desc "Telescope Help"})
(vim.keymap.set :n :<leader>pb :<cmd>TelescopeBuffers<CR>
                {:desc "Telescope Buffers"})

(vim.keymap.set :n :<leader>pk :<cmd>TelescopeKeymaps<CR>
                {:desc "Telescope Keymaps"})

(vim.keymap.set :n :<leader>gb :<cmd>TelescopeGitBranches<CR>
                {:desc "Telescope Git Branches"})

(vim.keymap.set :n :<leader>gs :<cmd>TelescopeGitStash<CR>
                {:desc "Telescope Git Stash"})

(vim.keymap.set :n :<leader>pt :<cmd>TelescopeTreesitter<CR>
                {:desc "Telescope Treesitter"})

(vim.keymap.set :n :<leader>pn :<cmd>TelescopeNoice<CR>
                {:desc "Telescope Noice"})

(vim.keymap.set :n :<leader>pN :<cmd>TelescopeNotify<CR>
                {:desc "Telescope Notify"})

(vim.api.nvim_create_autocmd :LspAttach
                             {:callback (fn [ev]
                                          (vim.keymap.set :n :<leader>ps
                                                          :<cmd>TelescopeDocumentSymbols<CR>
                                                          {:desc "Telescope Document Symbols"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :<leader>pw
                                                          :<cmd>TelescopeWorkspaceSymbols<CR>
                                                          {:desc "Telescope Workspace Symbols"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :gd
                                                          :<cmd>TelescopeDefinitions<CR>
                                                          {:desc "Telescope Definitions"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :gr
                                                          :<cmd>TelescopeReferences<CR>
                                                          {:desc "Telescope References"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :gi
                                                          :<cmd>TelescopeImplementations<CR>
                                                          {:desc "Telescope Implementations"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :gt
                                                          :<cmd>TelescopeTypeDefinitions<CR>
                                                          {:desc "Telescope Type Definitions"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :<leader>pd
                                                          :<cmd>TelescopeDiagnostics<CR>
                                                          {:desc "Telescope Diagnostics"
                                                           :buffer ev.buf}))})
