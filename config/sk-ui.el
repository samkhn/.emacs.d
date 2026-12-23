;;; sk-ui.el --- Fonts, colors, frames and mouse -*- lexical-binding: t; -*-

(scroll-bar-mode -1)
(tool-bar-mode -1)
(menu-bar-mode -1)
(set-fringe-mode '(1 . 1))
(setq column-number-mode t)
(setq visual-line-fringe-indicators '(left-curly-arrow right-curly-arrow))

;; ITERM2 MOUSE SUPPORT
(unless window-system
  (require 'mouse)
  (xterm-mouse-mode t)
  (defun track-mouse (e))
  (setq mouse-sel-mode t)
  )

(if (display-graphic-p)
    (progn
      (cond
       ((find-font (font-spec :name "Cascadia Mono"))
	(setq sk/font "Cascadia Mono-13"))
       ((find-font (font-spec :name "Consolas"))
	(setq sk/font "Consolas-13"))
       ((find-font (font-spec :name "Hack"))
	(setq sk/font "Hack-13"))
       ((find-font (font-spec :name "Monospace"))
	(setq sk/font "Monospace-13"))
       )
      (add-to-list 'default-frame-alist `(font . ,sk/font))
      (set-face-attribute 'default t :font sk/font)

      ;; Theme. What setting controls what?
      ;; comment := content inside /**/ or after // or ;;
      ;; comment delimiter := // or /**/ in C or ;; in lisp
      ;; constant := in std::string, the std
      ;; function name := void Do(), the Do
      ;; keyword := static, return keywords
      ;; string := content inside ""
      ;; type := std::string s; the string (std and s are covered elsewhere).
      ;; variable name := void Traverse(BST *tree); the tree
      ;; preprocessor := #include

      ;; Acme
      ;; (setq-default cursor-type 'bar)
      ;; (add-to-list 'default-frame-alist '(cursor-color . "black"))
      ;; (add-to-list 'default-frame-alist '(foreground-color . "black"))
      ;; (add-to-list 'default-frame-alist '(background-color . "#FFFFE9"))
      ;; (set-face-attribute 'fringe nil :background "#FFFFE9" :foreground "black")
      ;; (global-font-lock-mode 0)

      ;; Theme: salmon
      ;; (set-face-attribute 'font-lock-builtin-face nil :foreground "white")
      ;; (set-face-attribute 'font-lock-comment-face nil :foreground "salmon")
      ;; (set-face-attribute 'font-lock-comment-delimiter-face nil :foreground "dark salmon")
      ;; (set-face-attribute 'font-lock-constant-face nil :foreground "white")
      ;; (set-face-attribute 'font-lock-doc-face nil :foreground "dark salmon")
      ;; (set-face-attribute 'font-lock-function-name-face nil :foreground "white")
      ;; (set-face-attribute 'font-lock-keyword-face nil :foreground "white")
      ;; (set-face-attribute 'font-lock-string-face nil :foreground "dark salmon")
      ;; (set-face-attribute 'font-lock-type-face nil :foreground "white")
      ;; (set-face-attribute 'font-lock-variable-name-face nil :foreground "white")
      ;; (set-face-attribute 'font-lock-preprocessor-face nil :foreground "grey")
      ;; (set-face-attribute 'font-lock-warning-face nil :foreground "AntiqueWhite2")
      ;; (set-face-attribute 'region nil :background "#ff0000" :foreground "nil")
      ;; (set-face-attribute 'fringe nil :background "gray10" :foreground "grey")
      ;; (set-face-attribute 'highlight nil :background "#ff0000" :foreground "nil")
      ;; (set-face-attribute 'mode-line nil :background "grey" :foreground "gray20")
      ;; (add-to-list 'default-frame-alist '(cursor-color . "tomato"))
      ;; (add-to-list 'default-frame-alist '(foreground-color . "white"))
      ;; (add-to-list 'default-frame-alist '(background-color . "gray10"))
      ;; (global-hl-line-mode 1)
      ;; (set-face-attribute 'highlight nil :background "gray20" :foreground "nil")
      ;; (set-face-attribute 'hl-line nil :inherit nil :background "gray20")

      ;; Theme: solarized blue
      ;; (set-face-attribute 'font-lock-builtin-face nil :foreground "#ffffff")
      ;; (set-face-attribute 'font-lock-comment-face nil :foreground "#44b340")
      ;; (set-face-attribute 'font-lock-comment-delimiter-face nil :foreground "#8cde94")
      ;; (set-face-attribute 'font-lock-constant-face nil :foreground "#7ad0c6")
      ;; (set-face-attribute 'font-lock-doc-face nil :foreground "44b340")
      ;; (set-face-attribute 'font-lock-function-name-face nil :foreground "#ffffff")
      ;; (set-face-attribute 'font-lock-keyword-face nil :foreground "#ffffff")
      ;; (set-face-attribute 'font-lock-string-face nil :foreground "#2ec09c")
      ;; (set-face-attribute 'font-lock-type-face nil :foreground "#8cde94")
      ;; (set-face-attribute 'font-lock-variable-name-face nil :foreground "#c1d1e3")
      ;; (set-face-attribute 'font-lock-preprocessor-face nil :foreground "#8cde94")
      ;; (set-face-attribute 'font-lock-warning-face nil :foreground "#ffaa00")
      ;; (set-face-attribute 'region nil :background "#0000ff" :foreground "nil")
      ;; (set-face-attribute 'fringe nil :background "#062329" :foreground "white")
      ;; (set-face-attribute 'highlight nil :background "#0000ff" :foreground "nil")
      ;; (set-face-attribute 'mode-line nil :background "#d1b897" :foreground "#062329")
      ;; (add-to-list 'default-frame-alist '(cursor-color . "white"))
      ;; (add-to-list 'default-frame-alist '(foreground-color . "#d1b897"))
      ;; (add-to-list 'default-frame-alist '(background-color . "#062329"))

      ;; Theme: solarized gray
      ;; (set-face-attribute 'font-lock-builtin-face nil :foreground "#ffffff")
      ;; (set-face-attribute 'font-lock-comment-face nil :foreground "#d0d162")
      ;; (set-face-attribute 'font-lock-comment-delimiter-face nil :foreground "#d0d162")
      ;; (set-face-attribute 'font-lock-constant-face nil :foreground "#7ad0c6")
      ;; (set-face-attribute 'font-lock-doc-face nil :foreground "44b340")
      ;; (set-face-attribute 'font-lock-function-name-face nil :foreground "#ffffff")
      ;; (set-face-attribute 'font-lock-keyword-face nil :foreground "#ffffff")
      ;; (set-face-attribute 'font-lock-string-face nil :foreground "#2ec09c")
      ;; (set-face-attribute 'font-lock-type-face nil :foreground "#8cde94")
      ;; (set-face-attribute 'font-lock-variable-name-face nil :foreground "#c1d1e3")
      ;; (set-face-attribute 'font-lock-preprocessor-face nil :foreground "#8cde94")
      ;; (set-face-attribute 'font-lock-warning-face nil :foreground "#ffaa00")
      ;; (set-face-attribute 'region nil :background "#0000ff" :foreground "nil")
      ;; (set-face-attribute 'fringe nil :background "#292929" :foreground "white")
      ;; (set-face-attribute 'highlight nil :background "#0000ff" :foreground "nil")
      ;; (set-face-attribute 'mode-line nil :background "#d1b897" :foreground "#292929")
      ;; (add-to-list 'default-frame-alist '(cursor-color . "white"))
      ;; (add-to-list 'default-frame-alist '(foreground-color . "#d1b897"))
      ;; (add-to-list 'default-frame-alist '(background-color . "#292929"))

      ;; Theme: handmade hero
      ;; (set-face-attribute 'font-lock-builtin-face nil :foreground "#DAB98F")
      ;; (set-face-attribute 'font-lock-comment-face nil :foreground "gray50")
      ;; (set-face-attribute 'font-lock-constant-face nil :foreground "olive drab")
      ;; (set-face-attribute 'font-lock-doc-face nil :foreground "gray50")
      ;; (set-face-attribute 'font-lock-function-name-face nil :foreground "burlywood3")
      ;; (set-face-attribute 'font-lock-keyword-face nil :foreground "DarkGoldenrod3")
      ;; (set-face-attribute 'font-lock-string-face nil :foreground "olive drab")
      ;; (set-face-attribute 'font-lock-type-face nil :foreground "burlywood3")
      ;; (set-face-attribute 'font-lock-variable-name-face nil :foreground "burlywood3")
      ;; (add-to-list 'default-frame-alist '(cursor-color . "#40FF40"))
      ;; (add-to-list 'default-frame-alist '(foreground-color . "burlywood3"))
      ;; (add-to-list 'default-frame-alist '(background-color . "#161616"))
      ;; (global-hl-line-mode 1)
      ;; (set-face-attribute 'highlight nil :background "midnight blue" :foreground "nil")
      ;; (set-face-attribute 'hl-line nil :inherit nil :background "midnight blue")

      ;; Experiment: click to search
      (global-set-key (kbd "<mouse-3>") 'sk/click-to-search)

      (add-to-list 'default-frame-alist '(height . 50))
      (add-to-list 'default-frame-alist '(width . 100))
      (toggle-frame-maximized)

      (setq initial-frame-alist default-frame-alist)
      (setq special-display-frame-alist default-frame-alist))
  ;; Terminal graphical mode settings
  (set-variable 'frame-background-mode 'light)
  )

(provide 'sk-ui)
;;; sk-ui.el ends here
