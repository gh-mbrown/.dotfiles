(fn switch-source-header [bufnr client]
  (local method_name :textDocument/switchSourceHeader)
  (when (or (not client) (not (client:support_method method_name)))
    (vim.notify (string.format "method %s is not supported by any servers active on the current buffer"
                               method_name)))
  (local params (vim.lsp.util.make_text_document_params bufnr))
  (client:request method_name params
                  (fn [err result]
                    (when err
                      (error (tostring err)))
                    (if (not result)
                        (vim.notify "corresponding file cannot be determined")
                        (vim.cmd.edit (vim.uri_to_fname result))))
                  bufnr))

(fn symbol-info [bufnr client]
  (local method_name :textDocument/symbolInfo)
  (when (or (not client) (not (client:supports_method method_name)))
    (vim.notify "Clangd client not found" vim.log.levels.ERROR))
  (local win (vim.api.nvim_get_current_win))
  (local params (vim.lsp.util.make_position_params win client.offset_encoding))
  (client:request method_name params
                  (fn [err res]
                    (when (or (not err) (not= (length res) 0))
                      (let [container (string.format "container: %s"
                                                     (. res 1 :containerName))
                            name (string.format "name: %s" (. res 1 :name))]
                        (vim.lsp.util.open_floating_preview {1 name
                                                             2 container}
                                                            ""
                                                            {:height 2
                                                             :width (math.max (string.len name)
                                                                              (string.len container))
                                                             :focusable false
                                                             :focus false
                                                             :title "Symbol Info"}))))
                  bufnr))

{:cmd {1 :clangd}
 :filetypes {1 :c 2 :c.doxygen 3 :cpp 4 :cpp.doxygen 5 :objc 6 :objcpp 7 :cuda}
 :root_markers {1 :.clangd
                2 :.clang-tidy
                3 :.clang-format
                4 :compile_commands.json
                5 :compile_flags.txt
                6 :configure.ac
                7 :.git}
 :get_language_id (fn [_ ftype]
                    (let [t {:objc :objective-c
                             :objcpp :objective-cpp
                             :cuda :cuda-cpp}]
                      (or (. t ftype) ftype)))
 :capabilities {:textDocument {:completion {:editsNearCursor true}}
                :offsetEncoding {1 :utf-8 2 :utf-16}}
 :on_init (fn [client init_result]
            (if init_result.offsetEncoding
                (set client.offset_encoding init_result.offsetEncoding)))
 :on_attach (fn [client bufnr]
              (vim.api.nvim_buf_create_user_command bufnr
                                                    :LspClangdSwitchSourceHeader
                                                    (fn []
                                                      (switch-source-header bufnr
                                                                            client))
                                                    {:desc "Switch between source/header"})
              (vim.api.nvim_buf_create_user_command bufnr
                                                    :LspClangdShowSymbolInfo
                                                    (fn []
                                                      (symbol-info bufnr client))
                                                    {:desc "Show symbol info"}))}
