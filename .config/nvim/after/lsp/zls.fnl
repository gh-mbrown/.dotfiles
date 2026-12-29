{:cmd [:zls]
 :filetypes [:zig :zir]
 :root_markers [:zls.json :build.zig :.git]
 :workspace_required false
 :reuse_client (fn [client config]
                 (and (= client.name config.name) (not (client:is_stopped))
                      (or (= config.root_dir nil)
                          (= client.root_dir config.root_dir))))}
