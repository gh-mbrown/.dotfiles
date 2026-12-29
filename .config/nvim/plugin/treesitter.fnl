;; Parsers are installed by ./tresit, their queries are in queries/

;; Languages whose name differs from the filetype (or markdown code block name)
(local filetypes {:bash [:sh]
                  :c_sharp [:cs :csharp]
                  :git_config [:gitconfig]
                  :ini [:confini :dosini]
                  :json [:jsonc]
                  :make [:automake]
                  :ocaml_interface [:ocaml.interface :ocamlinterface]
                  :powershell [:ps1]
                  :python [:py]
                  :qmljs [:qml]
                  :xresources [:xdefaults]})

(var ignored {})
(each [_ ft (ipairs _G.ignore_files)]
  (tset ignored ft true))

(var ready false)
(fn setup []
  (when (not ready)
    (set ready true)
    (each [lang fts (pairs filetypes)]
      (vim.treesitter.language.register lang fts))))

(vim.api.nvim_create_autocmd :FileType
                             {:pattern :*
                              :callback (fn [ev]
                                          (when (not (. ignored ev.match))
                                            (setup)
                                            (let [lang (vim.treesitter.language.get_lang ev.match)]
                                              (when (and lang
                                                         (vim.treesitter.language.add lang))
                                                (pcall vim.treesitter.start
                                                       ev.buf lang))))
                                          nil)})

(vim.api.nvim_create_user_command :TreesitterList
                                  (fn []
                                    (let [buffer (require :buffer)
                                          langs {}]
                                      (each [_ path (ipairs (vim.api.nvim_get_runtime_file :parser/*.so
                                                                                           true))]
                                        (tset langs
                                              (vim.fn.fnamemodify path ":t:r")
                                              true))
                                      (let [names (vim.tbl_keys langs)]
                                        (table.sort names)
                                        (buffer.list_to_buffer names))))
                                  {})

(vim.keymap.set :n :<leader>sl :<cmd>TreesitterList<CR>
                {:desc "List Installed Treesitter"})

(vim.keymap.set :n :<leader>st :<cmd>InspectTree<CR>
                {:desc "Inspect Treesitter Tree"})

(vim.keymap.set :n :<leader>se :<cmd>EditQuery<CR>
                {:desc "Edit Treesitter Query"})
