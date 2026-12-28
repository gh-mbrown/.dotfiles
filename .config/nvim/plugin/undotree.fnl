(set vim.o.undofile true)
(set vim.o.undodir (.. (vim.fn.stdpath :data) :/undo))
(set vim.g.undotree_DiffCommand (if (= (vim.fn.has :win64) 1) :FC :diff))
(set vim.g.undotree_SetFocusWhenToggle 1)

(vim.keymap.set :n :<leader>uu :<cmd>UndotreeToggle<CR>
                {:desc "Toggle Undotree"})
