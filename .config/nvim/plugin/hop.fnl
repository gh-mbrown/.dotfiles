(fn load-hop-run-func [func ?pos]
  (fn []
    (vim.cmd.HopLoad)
    (let [hop (require :hop)
          hint (require :hop.hint)]
      ((. hop func) {:hint_position (. hint.HintPosition ?pos)}))))

(var loaded false)

(vim.api.nvim_create_user_command :HopLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :hop.nvim)
                                      (let [hop (require :hop)]
                                        (hop.setup {})))))

(vim.keymap.set :n :<leader>ew (load-hop-run-func :hint_words)
                {:desc "Hop Beginning Word"})

(vim.keymap.set :n :<leader>ep (load-hop-run-func :hint_patterns)
                {:desc "Hop Pattern"})

(vim.keymap.set :n :<leader>ee (load-hop-run-func :hint_words :END)
                {:desc "Hop End Word"})

(vim.keymap.set :n :<leader>em (load-hop-run-func :hint_words :MIDDLE)
                {:desc "Hop Middle Word"})
