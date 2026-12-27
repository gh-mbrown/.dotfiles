(local M {})
(set M.__index M)

(fn M.update-plugins []
  (each [_ v (ipairs (vim.pack.get))]
    (when v.active
      (vim.pack.update {1 v.spec.name}))))

(fn M.clean-plugins []
  (each [_ v (ipairs (vim.pack.get))]
    (when (not v.active)
      (vim.pack.del {1 v.spec.name}))))

(fn M.list-plugins []
  (let [plugins (icollect [_ v (ipairs (vim.pack.get))]
                  (when v.active
                    (let [str (string.gsub v.spec.name :https://github.com/ "")]
                      str)))
        buffers (require :buffer)]
    (table.sort plugins)
    (buffers.list_to_buffer plugins)))

M
