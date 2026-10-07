;;;; init.el --- Bootstrap: tangle and load config.org -*- lexical-binding: t; -*-

(let ((org-file (expand-file-name "config.org" user-emacs-directory)))
  (require 'org)
  (org-babel-load-file org-file))
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file) (load custom-file nil t))
