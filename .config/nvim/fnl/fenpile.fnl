(local M {})
(local fennel-version :1.6.1)
(local fennel-url (string.format :https://fennel-lang.org/downloads/fennel-%s.lua
                                 fennel-version))

(local site (vim.fs.joinpath (vim.fn.stdpath :data) :site))
(local fennel-path (.. site :/lua/fennel.lua))
(local config (or (vim.uv.fs_realpath (vim.fn.stdpath :config))
                  (vim.fn.stdpath :config)))

(local marker "-- fenpile: ")

(fn notify [msg level]
  (vim.notify (.. "fenpile: " msg) (or level vim.log.levels.INFO)))

(fn read [path]
  (case (io.open path :rb)
    f (let [text (f:read :*a)]
        (f:close)
        text)))

(fn mtime [path]
  (let [stat (vim.uv.fs_stat path)]
    (when stat
      (+ stat.mtime.sec (/ stat.mtime.nsec 1e9)))))

(fn normalize [path]
  (let [path (vim.fs.normalize (vim.fs.abspath path))]
    (or (vim.uv.fs_realpath path) path)))
