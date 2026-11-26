;;; -*- lexical-binding: t; -*-
(use-package haskell-mode
  :ensure t
  :hook (haskell-mode . lsp-deferred))

(use-package lsp-haskell
  :ensure t)

(defun my/haskell-eldoc-clear-empty-hover (&rest _)
  (when (and (derived-mode-p 'haskell-mode)
             lsp--hover-saved-bounds
             (or (null lsp--eldoc-saved-message)
                 (equal lsp--eldoc-saved-message "")))
    (setq-local lsp--hover-saved-bounds nil)))

(with-eval-after-load 'lsp-mode
  (advice-add 'lsp-eldoc-function :before
              #'my/haskell-eldoc-clear-empty-hover))

(let ((dir (expand-file-name "~/.ghcup/bin")))
  (add-to-list 'exec-path dir)
  (setenv "PATH" (concat dir path-separator (getenv "PATH")))
  )

(provide 'lang/my-haskell)
