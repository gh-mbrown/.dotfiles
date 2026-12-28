(fn load-hop-run-func [func pos]
  (fn []
    (vim.cmd.HopLoad)
    (let [hop (require :hop)
          hint (require :hop.hint)]
      ((. hop func) {:hint_position (. hint.HintPosition pos)}))))

(var loaded false)

(vim.api.nvim_create_user_command :HopLoad
                                  (fn []
                                    (when (not loaded)
                                      (set loaded true)
                                      (vim.cmd.packadd :hop.nvim)
                                      (let [hop (require :hop)]
                                        (hop.setup {})))))

(vim.api.nvim_create_user_command :HopBegWord (load-hop-run-func :hint_words)
                                  {})

(vim.api.nvim_create_user_command :HopPatternM
                                  (load-hop-run-func :hint_patterns) {})

(vim.api.nvim_create_user_command :HopEndWord
                                  (load-hop-run-func :hint_words :END) {})

(vim.api.nvim_create_user_command :HopMidWord
                                  (load-hop-run-func :hint_words :MIDDLE) {})

(vim.keymap.set :n :<leader>ew :<cmd>HopBegWord<CR>
                {:desc "Hop Beginning Word"})

(vim.keymap.set :n :<leader>ep :<cmd>HopPatternM<CR> {:desc "Hop Pattern"})
(vim.keymap.set :n :<leader>ee :<cmd>HopEndWord<CR> {:desc "Hop End Word"})
(vim.keymap.set :n :<leader>em :<cmd>HopMidWord<CR> {:desc "Hop Middle Word"})
