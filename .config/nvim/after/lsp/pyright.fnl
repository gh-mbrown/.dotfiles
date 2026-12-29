(fn set-python-path [command]
  (let [path command.args
        clients (vim.lsp.get_clients {:bufnr (vim.api.nvim_get_current_buf)
                                      :name :pyright})]
    (each [_ client (ipairs clients)]
      (if client.settings
          (set client.settings.python
               (vim.tbl_deep_extend :force client.settings.python
                                    {:pythonPath path}))
          (set client.config.settings
               (vim.tbl_deep_extend :force client.config.settings
                                    {:python {:python path}})))
      (client:notify :workspace/didChangeConfiguration {:settings nil}))))

{:cmd {1 :pyright-langserver 2 :--stdio}
 :filetypes {1 :python}
 :root_markers {1 :pyrightconfig.json
                2 :pyproject.toml
                3 :setup.py
                4 :setup.cfg
                5 :requirements.txt
                6 :Pipfile
                7 :.git
                3 :setup.py
                4 :setup.cfg
                5 :requirements.txt
                6 :Pipfile
                7 :.git
                3 :setup.py
                4 :setup.cfg
                5 :requirements.txt
                6 :Pipfile
                7 :.git}
 :settings {:pyright {:disableTaggedHints true}
            :python {:analysis {:autoSearchPaths true
                                :useLibraryCodeForTypes true
                                :diagnosticMode :openFilesOnly}}}
 :on_attach (fn [client bufnr]
              (vim.api.nvim_buf_create_user_command bufnr
                                                    :LspPyrightOrganizeImports
                                                    (fn []
                                                      (local params
                                                             {:command :pyright.organizeimports
                                                              :arguments {1 (vim.uri_from_bufnr bufnr)}})
                                                      (client.request :workspace/executeCommand
                                                                      params nil
                                                                      bufnr))
                                                    {:desc "Organize Imports"})
              (vim.api.nvim_buf_create_user_command bufnr
                                                    :LspPyrightSetPythonPath
                                                    set-python-path
                                                    {:desc "Reconfigure pyright with the provided python path"
                                                     :nargs 1
                                                     :complete :file}))}
