;;; -*- lexical-binding: t; -*-
(defun my-cc-setup ()
  (setq c-basic-offset 4)
  (c-set-offset 'innamespace 0)
  (c-set-offset 'access-label -4))

(use-package cc-mode
  :ensure nil
  :hook (((c-mode c++-mode) . lsp-deferred)
         ((c-mode c++-mode) . my-cc-setup)))

(with-eval-after-load 'lsp-mode
  (add-to-list 'lsp-disabled-clients 'clangd)

  (lsp-register-client
   (make-lsp-client
    :new-connection (lsp-stdio-connection '("clice" "serve"))
    :activation-fn (lsp-activate-on "c" "cpp")
    :server-id 'clice)))

(provide 'lang/my-cc)
