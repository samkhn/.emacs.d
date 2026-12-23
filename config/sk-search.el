;;; sk-search.el --- Searching code -*- lexical-binding: t; -*-

;; `C-c s' is `counsel-rg', see sk-completion.el

(use-package grep
  :ensure nil
  :defer t
  :init
  (when (executable-find "rg")
    (setq grep-command "rg -nS --no-heading "
          grep-use-null-device nil))
  (when (executable-find "csearch")
    (setq grep-use-null-device nil)
    (setq grep-program "csearch")
    (setq grep-command "csearch -n -f ^$(git rev-parse --show-toplevel || pwd) ")))

(use-package deadgrep
  :defer t)

(use-package dumb-jump
  :defer t
  :init
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate)
  (setq xref-show-definitions-function #'xref-show-definitions-completing-read))

;; experiment
(defun sk/click-to-search (*click)
  (interactive "e")
  (let ((p1 (posn-point (event-start *click))))
    (goto-char p1)
    (isearch-forward-symbol-at-point)))

(provide 'sk-search)
;;; sk-search.el ends here
