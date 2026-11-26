(require 'ef-themes)
(require 'ef-bio-theme)

(defconst ef-neon-colors
  '((black          "#242424")
    (red            "#f62b5a")
    (green          "#47b413")
    (yellow         "#e3c401")
    (blue           "#24acd4")
    (magenta        "#f2affd")
    (cyan           "#13c299")
    (white          "#e6e6e6")
    (black-bright   "#616161")
    (red-bright     "#ff4d51")
    (green-bright   "#35d450")
    (yellow-bright  "#e9e836")
    (blue-bright    "#5dc5f8")
    (magenta-bright "#feabf2")
    (cyan-bright    "#24dfc4")
    (white-bright   "#ffffff"))
  "Original regular and bright ANSI colors.  Edit these to change the theme.")

(defun ef-neon--blend (foreground background alpha)
  "Blend hexadecimal FOREGROUND over BACKGROUND using ALPHA from 0 to 1."
  (apply #'format "#%02x%02x%02x"
         (mapcar
          (lambda (offset)
            (round (+ (* alpha (string-to-number
                               (substring foreground offset (+ offset 2)) 16))
                      (* (- 1 alpha) (string-to-number
                                     (substring background offset (+ offset 2)) 16)))))
          '(1 3 5))))

(defconst ef-neon-palette
  (append
   ef-neon-colors
   ;; Neutral shades and readable secondary text.
   (let ((bg (cadr (assq 'black ef-neon-colors)))
         (fg (cadr (assq 'white ef-neon-colors))))
     (mapcar
      (lambda (entry)
        (list (car entry) (ef-neon--blend fg bg (cadr entry))))
      '((bg-dim 0.035) (bg-alt 0.075) (bg-active 0.20)
        (bg-inactive 0.025) (bg-popup 0.045) (fg-dim 0.60))))
   ;; Cover all hue variants used by inherited Ef/Modus faces.
   (apply #'append
          (mapcar
           (lambda (hue)
             (let* ((name (symbol-name hue))
                    (regular (cadr (assq hue ef-neon-colors)))
                    (bright (intern (concat name "-bright")))
                    (bg (cadr (assq 'black ef-neon-colors))))
               (append
                (mapcar
                 (lambda (suffix)
                   (list (intern (concat name suffix))
                         (if (member suffix '("-cooler" "-intense")) bright hue)))
                 '("-warmer" "-cooler" "-faint" "-intense"))
                (mapcar
                 (lambda (entry)
                   (list (intern (concat "bg-" name (car entry)))
                         (ef-neon--blend regular bg (cadr entry))))
                 '(("-nuanced" 0.12) ("-subtle" 0.22) ("-intense" 0.40))))))
           '(red green yellow blue magenta cyan)))
   ;; Both foreground and background ANSI mappings: exact original colors.
   (apply #'append
          (mapcar
           (lambda (entry)
             (let ((name (symbol-name (car entry))))
               (list (list (intern (concat "fg-term-" name)) (car entry))
                     (list (intern (concat "bg-term-" name)) (car entry)))))
           ef-neon-colors))
   '((bg-main black)
     (fg-main white)
     (fg-alt cyan-bright)
     (border black-bright)
     (cursor white-bright)
     (fringe bg-main)

     ;; Additional named colors used by Modus.
     (rust red) (gold yellow) (olive green) (slate blue)
     (indigo blue-bright) (maroon magenta) (pink magenta-bright)
     (bg-clay bg-red-nuanced) (bg-ochre bg-yellow-nuanced)
     (bg-lavender bg-magenta-nuanced) (bg-sage bg-green-nuanced)

     ;; Syntax highlighting.
     (builtin cyan)
     (comment fg-dim)
     (constant yellow)
     (docstring cyan)
     (docmarkup cyan-bright)
     (fnname blue-bright)
     (fnname-call blue)
     (keyword magenta)
     (preprocessor red)
     (string green)
     (type cyan-bright)
     (variable fg-main)
     (variable-use fg-main)
     (property cyan)
     (rx-backslash yellow)
     (rx-construct magenta-bright)
     (accent-0 blue-bright)
     (accent-1 magenta)
     (accent-2 cyan-bright)
     (accent-3 yellow)

     ;; Status, links and prompts.
     (err red) (warning yellow) (info cyan)
     (bg-err bg-red-nuanced)
     (bg-warning bg-yellow-nuanced)
     (bg-info bg-cyan-nuanced)
     (fg-link blue-bright)
     (fg-link-visited magenta)
     (fg-prompt cyan-bright)
     (keybind yellow)
     (name blue-bright)
     (identifier cyan)

     ;; Region, current line, completions, mode line and tabs.
     (bg-hl-line bg-alt)
     (bg-region bg-blue-subtle)
     (fg-region unspecified)
     (bg-completion bg-blue-subtle)
     (bg-hover bg-blue-subtle)
     (bg-hover-secondary bg-magenta-subtle)
     (bg-paren-match bg-cyan-subtle)
     (fg-paren-match white-bright)
     (bg-mode-line-active bg-active)
     (fg-mode-line-active white-bright)
     (border-mode-line-active border)
     (bg-mode-line-inactive bg-dim)
     (fg-mode-line-inactive fg-dim)
     (border-mode-line-inactive bg-dim)
     (bg-tab-bar bg-dim)
     (bg-tab-current bg-main)
     (bg-tab-other bg-alt)
     (fg-line-number-inactive black-bright)
     (fg-line-number-active yellow)

     ;; Search keeps readable text on tinted backgrounds.
     (bg-search-current bg-yellow-intense)
     (fg-search-current white-bright)
     (bg-search-lazy bg-blue-subtle)
     (fg-search-lazy white)
     (bg-search-static bg-yellow-subtle)
     (bg-search-replace bg-red-subtle)
     (bg-space-err bg-red-subtle)

     ;; Diff / Magit.
     (bg-added bg-green-nuanced)
     (bg-added-faint bg-green-nuanced)
     (bg-added-refine bg-green-subtle)
     (bg-added-fringe green)
     (fg-added green-bright)
     (bg-changed bg-yellow-nuanced)
     (bg-changed-faint bg-yellow-nuanced)
     (bg-changed-refine bg-yellow-subtle)
     (bg-changed-fringe yellow)
     (fg-changed yellow-bright)
     (bg-removed bg-red-nuanced)
     (bg-removed-faint bg-red-nuanced)
     (bg-removed-refine bg-red-subtle)
     (bg-removed-fringe red)
     (fg-removed red-bright)

     ;; Org headings and rainbow delimiters.
     (rainbow-0 white-bright)
     (rainbow-1 blue-bright)
     (rainbow-2 magenta)
     (rainbow-3 cyan-bright)
     (rainbow-4 yellow)
     (rainbow-5 green-bright)
     (rainbow-6 red)
     (rainbow-7 blue)
     (rainbow-8 magenta-bright)))
  "Palette layered over `ef-bio-palette'.")

(defgroup ef-neon nil
  "Personal Ef theme with a neon palette."
  :group 'ef-themes)

(defcustom ef-neon-palette-overrides nil
  "Additional palette overrides for ef-neon.  Reload the theme after changes."
  :group 'ef-neon
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme
 'ef-neon
 'my-ef-themes
 "Dark Ef variant with an exact 16-color neon terminal palette."
 'dark
 'ef-bio-palette
 'ef-neon-palette
 'ef-neon-palette-overrides)

(provide 'ef-neon-theme)
;;; ef-neon-theme.el ends here
