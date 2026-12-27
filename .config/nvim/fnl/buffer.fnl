(local M {})
(set M.__index M)
(fn M.list_to_buffer [lst]
  (let [bufnr (vim.api.nvim_create_buf false true)]
    (vim.api.nvim_buf_set_lines bufnr 0 -1 false lst)
    (set (. vim.bo bufnr :buftype) :nofile)
    (set (. vim.bo bufnr :bufhidden) :wipe)
    (set (. vim.bo bufnr :modifiable) false)
    (set (. vim.bo bufnr :readonly) true)
    (vim.api.nvim_open_win bufnr true {:split :below :win 0})))

M
