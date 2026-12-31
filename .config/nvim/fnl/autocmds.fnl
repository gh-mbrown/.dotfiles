(vim.api.nvim_create_autocmd :TextYankPost {:callback (fn [] (vim.hl.hl_op))})
(vim.api.nvim_create_autocmd :FileType
                             {:pattern :help
                              :callback (fn []
                                          (set vim.wo.number true)
                                          (set vim.wo.relateivenumber true))})

(vim.api.nvim_create_autocmd :FileType
                             {:pattern [:directory :checkhealth]
                              :callback (fn [ev]
                                          (set (. vim.bo ev.buf :bufhidden)
                                               :wipe))})

(vim.api.nvim_create_autocmd :FileType
                             {:callback (fn []
                                          (vim.opt_local.formatoptions:remove [:r
                                                                               :o]))})

(vim.api.nvim_create_autocmd :LspAttach
                             {:callback (fn [ev]
                                          (vim.keymap.set [:n :x] :<leader>ca
                                                          vim.lsp.buf.code_action
                                                          {:buffer ev.buf
                                                           :desc "Code Actions"})
                                          (vim.keymap.set :n :<leader>cr
                                                          vim.lsp.buf.rename
                                                          {:buffer ev.buf
                                                           :desc "Code rename"})
                                          (vim.keymap.set :n :<leader>cf
                                                          vim.lsp.buf.format
                                                          {:buffer ev.buf
                                                           :desc "Code Format"})
                                          (vim.keymap.set :n :gd
                                                          vim.lsp.buf.definition
                                                          {:buffer ev.buf
                                                           :desc "Goto Definition"})
                                          (vim.keymap.set :n :gi
                                                          vim.lsp.buf.implementation
                                                          {:buffer ev.buf
                                                           :desc "Goto Implementation"})
                                          (vim.keymap.set :n :gt
                                                          vim.lsp.buf.type_definition
                                                          {:buffer ev.buf
                                                           :desc "Goto Type Definition"})
                                          (vim.keymap.set :n :K
                                                          vim.lsp.buf.hover
                                                          {:buffer ev.buf
                                                           :desc "LSP Hover"})
                                          (vim.keymap.set :n :J
                                                          vim.diagnostic.open_float
                                                          {:buffer ev.buf
                                                           :desc "Hover Diagnostic Info"})
                                          (vim.lsp.inlay_hint.enable false
                                                                     {:bufnr ev.buf}))})

(vim.api.nvim_create_autocmd :LspAttach
                             {:once true
                              :callback (fn []
                                          (vim.diagnostic.config {:virtual_text {:spacing 4
                                                                                 :source :if_many
                                                                                 :prefix :●}
                                                                  :signs {:text {:vim.diagnostic.severity.ERROR :✘
                                                                                 :vim.diagnostic.severity.WARN :▲
                                                                                 :vim.diagnostic.severity.INFO :⚠
                                                                                 :vim.diagnostic.severity.HINT :⚡}}
                                                                  :underline true
                                                                  :update_in_insert false
                                                                  :severity_sort true
                                                                  :float {:focusable false
                                                                          :style :minimal
                                                                          :border :rounded
                                                                          :source :always
                                                                          :header ""
                                                                          :prefix ""}}))})

(when (not= vim.o.shadafile :NONE)
  (let [shada vim.o.shada]
    (set vim.o.shada "")
    (vim.api.nvim_create_autocmd :UIEnter
                                 {:once true
                                  :callback (fn []
                                              (vim.defer_fn (fn []
                                                              (set vim.o.shada
                                                                   shada)
                                                              (vim.cmd "silent! rshada"))
                                                1))})))
