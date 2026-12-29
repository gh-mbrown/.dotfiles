; Mini.Icons

(var icons-loaded false)
(vim.api.nvim_create_user_command :IconsLoad
                                  (fn []
                                    (when (not icons-loaded)
                                      (set icons-loaded true)
                                      (let [icons (require :mini.icons)]
                                        (icons.setup)))))

(vim.api.nvim_create_user_command :IconsTweakLsp
                                  (fn []
                                    (vim.cmd.IconsLoad)
                                    (let [icons (require :mini.icons)]
                                      (icons.tweak_lsp_kind))))

; Mini.Bufremove
(var bufremove-loaded false)
(vim.api.nvim_create_user_command :BufremoveLoad
                                  (fn []
                                    (when (not bufremove-loaded)
                                      (set bufremove-loaded true)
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

(vim.keymap.set :n :<leader>bp :<cmd>BufremoveHide<CR>
                {:desc "HideCurrentBuffer"})

; Mini.Cmdline

(var cmdline-loaded false)
(vim.api.nvim_create_user_command :CmdlineLoad
                                  (fn []
                                    (when (not cmdline-loaded)
                                      (set cmdline-loaded true)
                                      (let [cmd (require :mini.cmdline)]
                                        (cmd.setup {:autocomplete {:enable false}})))))

(vim.api.nvim_create_user_command :CmdlineOpen
                                  (fn []
                                    (vim.cmd.CmdlineLoad)
                                    (pcall vim.keymap.del {1 :n 2 :x} ::)
                                    (vim.api.nvim_feedkeys :: :ni false)))

(vim.keymap.set {1 :n 2 :x} :: :<cmd>CmdlineOpen<CR> {:desc "Open Cmdline"})

; Mini.Files

(var files-loaded false)
(vim.api.nvim_create_user_command :FilesLoad
                                  (fn []
                                    (when (not files-loaded)
                                      (set files-loaded true)
                                      (let [files (require :mini.files)]
                                        (files.setup {:mappings {:close :<esc>
                                                                 :go_in :<CR>
                                                                 :go_in_plus :<CR>
                                                                 :go_out :-
                                                                 :go_out_plus :-
                                                                 :synchronize :<M-w>}
                                                      :options {:permanent_delete false
                                                                :use_as_default_explorer false}
                                                      :windows {:preview true
                                                                :width_preview 75}}))
                                      (vim.cmd.IconsLoad))))

(vim.api.nvim_create_user_command :FilesOpen
                                  (fn [cmd]
                                    (vim.cmd.FilesLoad)
                                    (let [files (require :mini.files)
                                          name (if (not= cmd.args "")
                                                   cmd.args
                                                   (vim.api.nvim_buf_get_name 0))]
                                      (files.open name)))
                                  {:nargs :?})

(vim.api.nvim_create_user_command :FilesCWD
                                  (fn []
                                    (vim.cmd.FilesLoad)
                                    (let [files (require :mini.files)]
                                      (files.open (vim.fn.getcwd)))))

(vim.api.nvim_create_user_command :FilesClose
                                  (fn []
                                    (if files-loaded
                                        (let [files (require :mini.files)]
                                          (files.close)))))

(vim.api.nvim_create_autocmd :Filetype
                             {:pattern :directory
                              :callback (fn [ev]
                                          (vim.schedule (fn []
                                                          (vim.cmd.FilesOpen ev.file))))})

(vim.keymap.set :n :<leader>ff :<cmd>FilesOpen<CR> {:desc "Files Open"})
(vim.keymap.set :n :<leader>fc :<cmd>FilesCWD<CR> {:desc "Files Open CWD"})

; Mini.Notify

(var notify-loaded false)
(vim.api.nvim_create_user_command :NotifyLoad
                                  (fn []
                                    (when (not notify-loaded)
                                      (set notify-loaded true)
                                      (let [notify (require :mini.notify)]
                                        (notify.setup)))))

(set vim.notify (fn [...]
                  (vim.cmd.NotifyLoad)
                  (let [mini-notify (require :mini.notify)
                        notify (mini-notify.make_notify)]
                    (notify ...))))

; Mini.Pairs

(vim.api.nvim_create_autocmd :InsertEnter
                             {:once true
                              :callback (fn []
                                          (let [pairs (require :mini.pairs)]
                                            (pairs.setup {:modes {:insert true}})
                                            (let [open pairs.open]
                                              (set pairs.open
                                                   (fn [pair neigh-pattern]
                                                     (let [strings (require :strings)]
                                                       (if (strings.in-string?)
                                                           (vim.fn.strcharpart pair
                                                                               0
                                                                               1)
                                                           (open pair
                                                                 neigh-pattern))))))))})

; Mini.Pick

(var pick-loaded false)
(vim.api.nvim_create_user_command :PickLoad
                                  (fn []
                                    (when (not pick-loaded)
                                      (set pick-loaded true)
                                      (let [pick (require :mini.pick)]
                                        (pick.setup {:mappings {:delete_left :<M-d>
                                                                :scroll_down :<C-d>
                                                                :scroll_up :<C-u>}
                                                     :options {:use_cache true}}))
                                      (vim.cmd.IconsLoad))))

(fn load-pick-run-func [name func local-opts ?opts]
  (vim.api.nvim_create_user_command name
                                    (fn []
                                      (vim.cmd.PickLoad)
                                      (vim.cmd.FilesClose)
                                      (let [pick (require :mini.pick)]
                                        ((. pick.builtin func) local-opts ?opts)))))

(load-pick-run-func :PickFiles :cli {:command {1 :fd 2 :-tf 3 :-H}}
                    {:source {:show (fn [bufnr items query]
                                      (let [pick (require :mini.pick)]
                                        (pick.default_show bufnr items query
                                          {:show_icons true})))}})

(load-pick-run-func :PickGrep :grep_live)
(load-pick-run-func :PickHelp :help)
(load-pick-run-func :PickBuffers :buffers {:include_current false})
(vim.keymap.set :n :<leader>pf :<cmd>PickFiles<CR> {:desc "Pick Files"})
(vim.keymap.set :n :<leader>pg :<cmd>PickGrep<CR> {:desc "Pick Grep"})
(vim.keymap.set :n :<leader>ph :<cmd>PickHelp<CR> {:desc "Pick Help"})
(vim.keymap.set :n :<leader>pb :<cmd>PickBuffers<CR> {:desc "Pick Buffers"})

; Mini.Extra

(var extra-loaded false)
(vim.api.nvim_create_user_command :ExtraLoad
                                  (fn []
                                    (when (not extra-loaded)
                                      (set extra-loaded true)
                                      (vim.cmd.PickLoad)
                                      (let [extra (require :mini.extra)]
                                        (extra.setup)))))

(fn load-extra-run-func [name func ?local-opts ?opts]
  (vim.api.nvim_create_user_command name
                                    (fn []
                                      (vim.cmd.ExtraLoad)
                                      (vim.cmd.FilesClose)
                                      (let [extra (require :mini.extra)]
                                        ((. extra.pickers func) ?local-opts
                                                                ?opts)))))

(load-extra-run-func :PickDiagnostic :diagnostic)
(load-extra-run-func :PickGitBranches :git_branches)
(load-extra-run-func :PickGitCommits :git_commits)
(load-extra-run-func :PickGitFiles :git_files)
(load-extra-run-func :PickGitHunks :git_hunks {:n_context 1})
(load-extra-run-func :PickKeymaps :keymaps)
(load-extra-run-func :PickDocumentSymbols :lsp {:scope :document_symbol})
(load-extra-run-func :PickWorkspaceSymbols :lsp {:scope :workspace_symbol})
(load-extra-run-func :PickBufLines :buf_lines {:scope :current})
(vim.keymap.set :n :<leader>gb :<cmd>PickGitBranches<CR>
                {:desc "Pick Git Branches"})

(vim.keymap.set :n :<leader>gc :<cmd>PickGitCommits<CR>
                {:desc "Pick Git Commits"})

(vim.keymap.set :n :<leader>pp :<cmd>PickGitFiles<CR> {:desc "Pick Git Files"})
(vim.keymap.set :n :<leader>gh :<cmd>PickGitHunks<CR> {:desc "Pick Git Hunks"})
(vim.keymap.set :n :<leader>pk :<cmd>PickKeymaps<CR> {:desc "Pick Keymaps"})
(vim.keymap.set :n :<leader>pc :<cmd>PickBufLines<CR> {:desc "Pick Buf Lines"})

(vim.api.nvim_create_autocmd :LspAttach
                             {:callback (fn [ev]
                                          (vim.keymap.set :n :<leader>pd
                                                          :<cmd>PickDiagnostic<CR>
                                                          {:desc "Pick Diagnositics"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :<leader>ps
                                                          :<cmd>PickDocumentSymbols<CR>
                                                          {:desc "Pick Document Symbols"
                                                           :buffer ev.buf})
                                          (vim.keymap.set :n :<leader>pw
                                                          :<cmd>PickWorkspaceSymbols<CR>
                                                          {:desc "Pick Workspace Symbols"
                                                           :buffer ev.buf}))})

; Mini.Statusline

(vim.api.nvim_create_autocmd :UIEnter
                             {:once true
                              :callback (fn []
                                          (vim.defer_fn (fn []
                                                          (let [sl (require :mini.statusline)]
                                                            (sl.setup {:content {:active (fn []
                                                                                           (let [(mode mode_hl) (sl.section_mode {:trunc_width 120})
                                                                                                 diagnostics (sl.section_diagnostics {:trunc_width 75})
                                                                                                 lsp (sl.section_lsp {:trunc_width 75})
                                                                                                 location (sl.section_location {:trunc_width 75})]
                                                                                             (sl.combine_groups {1 {:hl mode_hl
                                                                                                                    :strings {1 (string.upper mode)}}
                                                                                                                 2 {:hl :MiniStatuslineDevInfo
                                                                                                                    :strings {1 diagnostics
                                                                                                                              2 "%{FugitiveStatusline()}"}}
                                                                                                                 3 :%<
                                                                                                                 4 {:hl :MiniStatuslineFilename
                                                                                                                    :strings {1 :%f%m%r}}
                                                                                                                 5 :%=
                                                                                                                 6 {:hl :MiniStatuslineFileinfo
                                                                                                                    :strings {1 lsp}}
                                                                                                                 7 {:hl mode_hl
                                                                                                                    :strings {1 location}}})))}})))
                                            1))})

; Mini.Completion

(var completion-loaded false)
(vim.api.nvim_create_user_command :CompletionLoad
                                  (fn []
                                    (when (not completion-loaded)
                                      (set completion-loaded true)
                                      (set vim.o.pumheight 10)
                                      (let [completion (require :mini.completion)]
                                        (vim.cmd.IconsTweakLsp)
                                        (completion.setup {:delay {:completion 0
                                                                   :info 0
                                                                   :signature 0}
                                                           :lsp_completion {:source_func :omnifunc
                                                                            :auto_setup false}}))
                                      (set vim.o.completeopt
                                           "menuone,noinsert,fuzzy,nosort")
                                      (set vim.o.complete ".,w,b,kspell")
                                      (set vim.o.pumborder :rounded)
                                      (vim.keymap.set :i :<CR>
                                                      (fn []
                                                        (let [pairs (require :mini.pairs)]
                                                          (if (= (vim.fn.pumvisible)
                                                                 1)
                                                              (.. :<C-e>
                                                                  (pairs.cr))
                                                              (pairs.cr))))
                                                      {:expr true}))))

(vim.api.nvim_create_autocmd :InsertEnter {:once true :command :CompletionLoad})
(vim.api.nvim_create_autocmd :LspAttach
                             {:callback (fn [args]
                                          (set (. vim.bo args.buf :omnifunc)
                                               :v:lua.MiniCompletion.completefunc_lsp))})

(vim.api.nvim_create_autocmd :InsertCharPre
                             {:callback (fn []
                                          (when (not= vim.bo.buftype :prompt)
                                            (let [strings (require :strings)]
                                              (set (vim.b.minicompletion_disable)
                                                   (or (= vim.v.char "\"")
                                                       (= vim.v.char "'")
                                                       (strings.in-string?)
                                                       false)))))})

; Mini.Bracketed

(var bracketed-loaded true)
(vim.api.nvim_create_user_command :BracketedLoad
                                  (fn []
                                    (when (not bracketed-loaded)
                                      (set bracketed-loaded true)
                                      (let [bracket (require :mini.bracketed)
                                            suffix {:suffix ""}]
                                        (bracket.setup {:buffer suffix
                                                        :comment suffix
                                                        :conflict suffix
                                                        :diagnostic suffix
                                                        :file suffix
                                                        :indent suffix
                                                        :jump suffix
                                                        :location suffix
                                                        :multicursor suffix
                                                        :oldfile suffix
                                                        :quickfix suffix
                                                        :treesitter suffix
                                                        :undo suffix
                                                        :window suffix
                                                        :yank suffix})))))

(fn load-bracketed-run-func [name func direction ?opts]
  (vim.api.nvim_create_user_command name
                                    (fn []
                                      (vim.cmd.BracketedLoad)
                                      (let [bracket (require :mini.bracketed)]
                                        ((. bracket func) direction ?opts)))))

(load-bracketed-run-func :BracketedQuickfixNext :quickfix :forward)
(load-bracketed-run-func :BracketedQuickfixPrev :quickfix :backward)
(load-bracketed-run-func :BracketedQuickfixFirst :quickfix :first)
(load-bracketed-run-func :BracketedQuickfixLast :quickfix :last)
(vim.keymap.set :n "]q" :<cmd>BracketedQuickfixNext<CR>
                {:desc "Next Quickfix Item"})

(vim.keymap.set :n "[q" :<cmd>BracketedQuickfixPrev<CR>
                {:desc "Prev Quickfix Item"})

(vim.keymap.set :n "[Q" :<cmd>BracketedQuickfixFirst<CR>
                {:desc "First Quickfix Item"})

(vim.keymap.set :n "]Q" :<cmd>BracketedQuickfixLast<CR>
                {:desc "Last Quickfix Item"})
