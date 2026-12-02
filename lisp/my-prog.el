;;; -*- lexical-binding: t; -*-
(savehist-mode 1)
                 
(setq enable-recursive-minibuffers t
      read-extended-command-predicate #'command-completion-default-include-p
      minibuffer-prompt-properties
      '(read-only t cursor-intangible t face minibuffer-prompt))
(add-hook 'minibuffer-setup-hook #'cursor-intangible-mode)

(use-package lsp-mode
  :ensure t
  :init
  (setq lsp-enable-indentation nil
        lsp-enable-on-type-formatting nil)
  :commands (lsp lsp-deferred)
  :custom
  (lsp-eldoc-enable-hover t)
  (lsp-headerline-breadcrumb-enable nil)
  (lsp-eldoc-render-all t))

(use-package yasnippet
  :ensure t
  :demand t
  :config
  (yas-global-mode 1))

(with-eval-after-load 'yasnippet
  (define-key yas-keymap (kbd "C-j") #'yas-next-field)
  (define-key yas-keymap (kbd "C-k") #'yas-prev-field)

  (define-key yas-keymap (kbd "TAB")
    #'yas-next-field-or-maybe-expand)
  (define-key yas-keymap (kbd "<backtab>")
    #'yas-prev-field)
  )

(add-hook 'lsp-completion-mode-hook
          (lambda ()
            (when lsp-completion-mode
              (setq-local company-backends
                          (cons 'company-files
                                (remove 'company-files company-backends))))))

(with-eval-after-load 'lsp-mode
  (setq lsp-completion-show-detail t
        lsp-signature-function #'lsp-signature-posframe
        lsp-signature-auto-activate
        '(:on-trigger-char :after-completion :on-server-request))
  (setq lsp-signature-posframe-params
        (plist-put lsp-signature-posframe-params :height nil))
  (setq lsp-signature-posframe-params
        (plist-put lsp-signature-posframe-params :max-height 10)))

(use-package eldoc
  :ensure t
  :defer t
  :init
  (setq eldoc-echo-area-use-multiline-p 1)
  (setq eldoc-echo-area-display-truncation-message nil)
  :custom
  (eldoc-echo-area-prefer-doc-buffer t)
  (eldoc-echo-area-prefer-doc-buffer t))

(defun my/eldoc-diagnostics-first ()
  (when (and (bound-and-true-p lsp-managed-mode)
             (bound-and-true-p flymake-mode))
    (setq-local eldoc-documentation-strategy
                #'eldoc-documentation-compose-eagerly)
    (remove-hook 'eldoc-documentation-functions
                 #'flymake-eldoc-function t)
    (add-hook 'eldoc-documentation-functions
              #'flymake-eldoc-function nil t)))

(add-hook 'lsp-managed-mode-hook #'my/eldoc-diagnostics-first)
(add-hook 'flymake-mode-hook #'my/eldoc-diagnostics-first)

(use-package vertico
  :ensure t
  :custom
  (vertico-cycle t)                     
  :init
  (vertico-mode 1))
 
(use-package vertico-directory
  :ensure nil                           ; входит в пакет vertico
  :after vertico
  :bind (:map vertico-map
              ("RET"   . vertico-directory-enter)
              ("DEL"   . vertico-directory-delete-char)
              ("M-DEL" . vertico-directory-delete-word)))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-pcm-leading-wildcard t))

(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))

(use-package consult
  :ensure t
  :init
  (setq xref-show-xrefs-function       #'consult-xref
        xref-show-definitions-function #'consult-xref)
  :config
  (dolist (re '("\\`\\*Messages\\*\\'" "\\`\\*Warnings\\*\\'"
                "\\`\\*Compile-Log\\*\\'" "\\`\\*Flycheck"
                "\\`\\*EGLOT" "\\`\\*eldoc"))
    (add-to-list 'consult-buffer-filter re t))
  (setq consult-narrow-key "<"))

(use-package company
  :ensure t
  :hook (prog-mode . company-mode)
  :custom
  (company-backends '(company-capf))
  (company-minimum-prefix-length 2)
  (company-idle-delay 0.1)              
  (company-selection-wrap-around t)
  (company-tooltip-align-annotations t)
  :config
  (define-key company-active-map (kbd "TAB")   nil)
  (define-key company-active-map (kbd "<tab>") nil))

(use-package flymake
  :ensure nil
  :hook (prog-mode . flymake-mode)
  :custom
  (flymake-show-diagnostics-at-end-of-line nil)
  (flymake-fringe-indicator-position nil)
  (flymake-no-changes-timeout 0.5))

(use-package colorful-mode
  :ensure t
  :hook (prog-mode . colorful-mode)
  :custom
  (colorful-use-prefix t)
  (colorful-only-strings 'only-prog)
  (colorful-prefix-string "■")
  :config
  (add-to-list 'colorful-extra-color-keyword-functions
               '(qml-mode . colorful-add-web-color-names)))

(use-package markdown-mode
  :ensure t
  :mode (("README\\.md\\'" . gfm-mode)
         ("\\.md\\'"       . markdown-mode))
  :hook (markdown-mode . visual-line-mode)
  :custom
  (markdown-fontify-code-blocks-natively t)
  (markdown-header-scaling t) 
  (markdown-hide-urls t)         
  (markdown-command "pandoc -f gfm"))               

(use-package shr
  :ensure nil
  :custom
  (shr-use-fonts nil)     
  (shr-use-colors nil)    
  (shr-max-width 90))     

(use-package minuet
  :ensure t
  :bind
  (("M-i" . my/minuet-show)
   :map minuet-active-mode-map
   ("RET"      . minuet-accept-suggestion)
   ("<return>" . minuet-accept-suggestion)
   ("<escape>" . minuet-dismiss-suggestion))
  
  :config
  (setq minuet-provider 'openai-fim-compatible
        minuet-n-completions 1
        minuet-context-window 1024)
  (plist-put minuet-openai-fim-compatible-options :end-point "http://localhost:11434/v1/completions")
  (plist-put minuet-openai-fim-compatible-options :name "Ollama")
  (plist-put minuet-openai-fim-compatible-options :api-key "TERM")
  (plist-put minuet-openai-fim-compatible-options :model "qwen2.5-coder:1.5b-base")
  (minuet-set-optional-options minuet-openai-fim-compatible-options :max_tokens 64)
  (defun my/minuet-dismiss-on-other-key ()
    (when (and (bound-and-true-p minuet-active-mode)
               (not (memq this-command
                          '(minuet-accept-suggestion
                            minuet-dismiss-suggestion
                            minuet-show-suggestion
                            my/minuet-show))))
      (minuet-dismiss-suggestion)))
  (defun my/minuet-show ()
    "Закрыть всплывающий список автодополнения и запросить подсказку minuet."
    (interactive)
    (when (and (bound-and-true-p company-mode) (fboundp 'company-abort))
      (company-abort))
    (when (fboundp 'corfu-quit)
      (corfu-quit))
    (minuet-show-suggestion))
  (add-hook 'pre-command-hook #'my/minuet-dismiss-on-other-key))

(add-to-list 'load-path (expand-file-name "lang" (file-name-directory load-file-name)))

(require 'lang/my-haskell)
(require 'lang/my-cmake)
(require 'lang/my-qml)
(require 'lang/my-cc)

(provide 'my-prog)
