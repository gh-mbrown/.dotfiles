(local M {})
(set M.__index {})

(fn M.in-string? []
  (let [(ok parser) (pcall vim.treesitter.get_parser 0 nil {:error false})]
    (when (and ok parser)
      (let [[lnum col] (vim.api.nvim_win_get_cursor 0)
            row (- lnum 1)]
        (parser:parse [row lnum])
        (var node
             (vim.treesitter.get_node {:pos [row (math.max 0 (- col 1))]
                                       :ignore_injections false}))
        (var found false)
        (while (and node (not found))
          (let [kind (node:type)
                (sr sc er ec) (node:range)
                inside? (and (or (< sr row) (and (= sr row) (< sc col)))
                             (or (< row er) (and (= row er) (< col ec))))]
            (if (or (kind:find :interpolation) (kind:find :substitution))
                (set node nil)
                (and inside? (kind:find :string))
                (set found true)
                (set node (node:parent)))))
        found))))

M
