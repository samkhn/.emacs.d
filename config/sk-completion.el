;;; sk-completion.el --- Minibuffer completion -*- lexical-binding: t; -*-

(use-package ivy
  :demand t
  :init
  (setq ivy-use-virtual-buffers t)
  (setq enable-recursive-minibuffers t)
  ;; enable this if you want `swiper' to use it
  (setq search-default-mode #'char-fold-to-regexp)
  :bind ("C-x b" . ivy-switch-buffer)
  :config (ivy-mode 1))

(use-package counsel
  :bind (("M-x" . counsel-M-x)
         ("C-x C-f" . counsel-find-file)
         ("C-x C-r" . counsel-recentf)
         ("C-c s" . counsel-rg)))

(use-package swiper
  :bind ("C-s" . swiper-isearch))

(provide 'sk-completion)
;;; sk-completion.el ends here
