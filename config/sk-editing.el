;;; sk-editing.el --- Editing, files and history -*- lexical-binding: t; -*-

(setq ring-bell-function 'ignore)
(setq use-short-answers t)
(setq inhibit-startup-screen t)

(set-language-environment "UTF-8")
(setq-default buffer-file-coding-system 'utf-8-unix)

(setq auto-save-default nil)
(setq create-lockfiles nil)
(setq make-backup-files nil)

;;(add-hook 'before-save-hook 'delete-trailing-whitespace)
(setq show-trailing-whitespace t)

(defun sk/kill-back-to-indentation ()
  "Kill from point back to the first non-whitespace character on the line."
  (interactive)
  (let ((prev-pos (point)))
    (back-to-indentation)
    (kill-region (point) prev-pos)))
(global-set-key (kbd "C-M-<backspace>") 'sk/kill-back-to-indentation)
(global-set-key (kbd "RET") 'newline-and-indent)

;; Bookmarks
;; ‘C-x r m’ – set a bookmark at the current location (e.g. in a file)
;; ‘C-x r b’ – jump to a bookmark
;; ‘C-x r l’ – list your bookmarks
;; ‘M-x bookmark-delete’ – delete a bookmark by name

(use-package windmove
  :ensure nil
  :config (windmove-default-keybindings))

(use-package recentf
  :ensure nil
  :init (setq recentf-max-saved-items 50)
  :config (recentf-mode 1))

(use-package savehist
  :ensure nil
  :init (setq history-length 25)
  :config (savehist-mode 1))

(use-package saveplace
  :ensure nil
  :config (save-place-mode 1))

(use-package autorevert
  :ensure nil
  :config (global-auto-revert-mode 1))

(use-package delsel
  :ensure nil
  :config (delete-selection-mode 1))

(use-package paren
  :ensure nil
  :init (setq show-paren-style 'parenthesis)
  :config (show-paren-mode 1))

;; `M-/` is dabbrev expand
(use-package dabbrev
  :ensure nil
  :defer t
  :init (setq dabbrev-case-fold-search t))

(use-package hippie-exp
  :ensure nil
  :defer t
  :init
  (setq hippie-expand-try-functions-list
        '(
          try-expand-dabbrev
          try-expand-dabbrev-all-buffers
          ;; try-expand-dabbrev-from-kill
          try-complete-lisp-symbol-partially
          try-complete-lisp-symbol
          try-complete-file-name-partially
          try-complete-file-name
          ;; try-expand-all-abbrevs
          try-expand-list
          try-expand-line
          )))

;; Change `:disabled' to `:demand' to turn this on
(use-package dired-preview
  :disabled t
  :init
  (setq dired-preview-delay 0.7)
  (setq dired-preview-max-size (expt 2 20))
  ;; (setq dired-preview-ignored-extensions-regexp
  ;;         (concat "\\."
  ;;                 "\\(gz\\|"
  ;;                 "zst\\|"
  ;;                 "tar\\|"
  ;;                 "xz\\|"
  ;;                 "rar\\|"
  ;;                 "zip\\|"
  ;;                 "iso\\|"
  ;;                 "epub"
  ;;                 "\\)"))
  :config (dired-preview-global-mode 1))

(provide 'sk-editing)
;;; sk-editing.el ends here
