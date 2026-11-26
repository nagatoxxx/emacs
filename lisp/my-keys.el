;;; -*- lexical-binding: t; -*-
(defun my-open-config ()
  "open init.el"
  (interactive)
  (find-file (locate-user-emacs-file "init.el")))

(defun my-flymake-show-buffer-diagnostics ()
  (interactive)
  (let ((diag (car (flymake-diagnostics (point)))))
    (if (and diag (> (cdr (func-arity #'flymake-show-buffer-diagnostics)) 0))
        (flymake-show-buffer-diagnostics diag)
      (flymake-show-buffer-diagnostics))))

(my-leader
  "SPC" '(projectile-find-file               :wk "find file in project")
  ":"   '(execute-extended-command           :wk "M-x")
  "w"   '(evil-avy-goto-word-0               :wk "jump to word")
  "|"   '(evil-window-vsplit                 :wk "split right")
  "_"   '(evil-window-split                  :wk "split below")

  ;; buffers
  "b"  '(:ignore t            :wk "buffer") "bb" '(consult-buffer       :wk "switch")
  "br" '(revert-buffer-quick  :wk "revert")

  ;; files
  "f"  '(:ignore t            :wk "file")
  "ff" '(find-file            :wk "find")
  "fR" '(rename-visited-file  :wk "rename")
  "fs" '(save-buffer          :wk "save")
  "fp" '(my-open-config       :wk "open config")

  ;; search
  "s"  '(:ignore t            :wk "search")
  "ss" '(consult-line         :wk "in buffer")
  "sg" '(consult-ripgrep      :wk "grep")
  "sf" '(consult-find         :wk "file by name")
  "si" '(consult-imenu        :wk "imenu")

  ;; project
  "p"  '(:ignore t                     :wk "project")
  "pp" '(projectile-switch-project     :wk "switch project")
  "pC" '(projectile-configure-project  :wk "configure")
  "pc" '(projectile-compile-project    :wk "compile")
  "pt" '(projectile-test-project       :wk "test")
  "pr" '(projectile-run-project        :wk "run")
  "pa" '(recompile                     :wk "recompile (again)")

  ;; code

  ;; errors
  "e"  '(:ignore t                            :wk "errors")
  "ee" '(consult-flymake                      :wk "jump to diagnostic")
  "el" '(my-flymake-show-buffer-diagnostics   :wk "buffer diagnostics")
  "eL" '(flymake-show-project-diagnostics     :wk "project diagnostics")

  ;; git
  "g"  '(:ignore t              :wk "git")
  "gs" '(magit-status           :wk "status")
  "gg" '(magit-dispatch         :wk "dispatch")
  "gl" '(magit-log-buffer-file  :wk "log for file")
  "gb" '(magit-blame-addition   :wk "blame")
  "gh" '(diff-hl-show-hunk      :wk "show hunk")
  "gS" '(diff-hl-stage-dwim     :wk "stage hunk")
  "gR" '(diff-hl-revert-hunk    :wk "revert hunk")

  ;; open
  "o"  '(:ignore t            :wk "open")
  "ot" '(my/toggle-vterm      :wk "terminal")
  "op" '(treemacs             :wk "project tree")
  "oP" '(treemacs-find-file   :wk "reveal file in tree")
  "om" '(minimap-mode         :wk "toggle minimap")
  "od" '(eldoc-doc-buffer     :wk "documentation")

  ;; toggles
  "t"  '(:ignore t                  :wk "toggle")
  "tt" '(consult-theme              :wk "theme")
  "tl" '(display-line-numbers-mode  :wk "line numbers")
  "tw" '(visual-line-mode           :wk "word wrap")
  "tb" '(global-blamer-mode         :wk "blame current line")

  ;; narrowing
  "n"  '(:ignore t           :wk "narrow")
  "nn" '(my-narrow-dwim      :wk "toggle narrow")
  "nf" '(narrow-to-defun     :wk "narrow to function")
  "nw" '(widen               :wk "widen")

  "h"  '(:keymap help-map        :wk "help")

  ;; session
  "q"  '(:ignore t                  :wk "quit")
  "qq" '(evil-quit                  :wk "quit buffer")
  "qr" '(restart-emacs              :wk "restart emacs"))

(with-eval-after-load 'lsp-mode
  (my-leader :keymaps 'lsp-mode-map
    "c"  '(:ignore t                 :wk "code")
    "cd" '(lsp-find-definition       :wk "definition")
    "cD" '(lsp-find-declaration      :wk "declaration")
    "cR" '(lsp-find-references       :wk "references")
    "ci" '(lsp-find-implementation   :wk "implementations")
    "ca" '(lsp-execute-code-action   :wk "code actions")
    "cr" '(lsp-rename                :wk "rename")))

(provide 'my-keys)
