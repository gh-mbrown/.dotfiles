(vim.keymap.set :x :<leader>y "\"+y" {:desc "Yank to register"})
(vim.keymap.set :n :<leader>rr :<cmd>restart<CR> {:desc "Restart Nvim"})
(vim.keymap.set :n :<leader>cl "<cmd>checkhealth vim.lsp<CR>"
                {:desc "Check LSP Health"})

(vim.keymap.set :n :<leader>ws :<cmd>split<CR> {:desc "Split Screen"})
(vim.keymap.set :n :<leader>wv :<cmd>vsplit<CR> {:desc "Split Screen Vertical"})
(vim.keymap.set :n :<leader>wq :<cmd>close<CR> {:desc "Close Window"})
(vim.keymap.set :n :<leader>wc :<cmd>only<CR>
                {:desc "Close Not Current Windows"})

(vim.keymap.set :n :<leader>wt :<cmd>tabclose<CR> {:desc "Close Tab"})
(vim.keymap.set :n :<leader>ww :<C-w>w {:desc "Change to next window"})
(vim.keymap.set :n :<leader>wp :<C-w>p {:desc "Change to previous window"})
(vim.keymap.set :n :<leader>i :<cmd>Inspect<CR> {:desc :Inspect})
(vim.keymap.set :x :< :<gv {:desc :Outdent})
(vim.keymap.set :x :> :>gv {:desc :Indent})
(vim.keymap.set :n :< :<< {:desc :Outdent})
(vim.keymap.set :n :> :>> {:desc :Indent})
(vim.keymap.set :x :p :P {:desc :Paste})
(vim.keymap.set :x :J ":m '>+1<CR>gv=gv" {:desc "Move Lines Down" :silent true})
(vim.keymap.set :x :K ":m '<-2<CR>gv=gv" {:desc "Move Lines Up" :silent true})
(vim.keymap.set :n :<M-n> :<cmd>nohlsearch<CR> {:desc "Clear highlight search"})
(vim.keymap.set :n :<M-q> "<cmd>cexpr [] | cclose<CR>"
                {:desc "Close and clear quickfix list"})
