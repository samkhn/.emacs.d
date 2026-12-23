;;; sk-langs.el --- Other programming languages -*- lexical-binding: t; -*-

(use-package nasm-mode
  :defer t)

(use-package zig-mode
  :mode "\\.\\(zig\\|zon\\)\\'")

(use-package rust-mode
  :mode "\\.rs\\'"
  :bind (:map rust-mode-map ("C-c f" . sk/rust-format))
  :config
  ;; rust-mode calls these around saving: format with my function instead
  (defun rust-before-save-method ()
    (sk/rust-format))
  (defun rust-after-save-method ()))

(use-package go-mode
  :pin melpa ; the NonGNU release is too old for go.work files
  :mode "\\.go\\'"
  :bind (:map go-mode-map ("C-c f" . sk/golang-fmt)))

(use-package python
  :ensure nil
  :defer t
  :bind (:map python-mode-map ("C-c f" . sk/python-fmt)))

(use-package js
  :ensure nil
  :defer t
  :bind (:map js-mode-map ("C-c f" . sk/js-fmt)))

;; Not on ELPA
;; (use-package tsx-mode
;;   :ensure nil
;;   :mode "\\.[jt]s[x]?\\'")

(use-package elixir-mode
  :defer t
  :bind (:map elixir-mode-map ("C-c f" . elixir-format)))

;; Ocaml
;; Install opam, then install merlin w/ opam install merlin
(use-package tuareg
  :mode ("\\.\\(ml\\)" . tuareg-mode)
  :init
  (let ((opam-share (ignore-errors (car (process-lines "opam" "var" "share")))))
    (when (and opam-share (file-directory-p opam-share))
      (add-to-list 'load-path (expand-file-name "emacs/site-lisp" opam-share))
      (autoload 'merlin-mode "merlin" nil t nil)
      (add-hook 'tuareg-mode-hook 'merlin-mode t)
      (add-hook 'caml-mode-hook 'merlin-mode t))))

;; Vendored: version 1.29, Emacs comes with a different one
;; .pl files are Perl. For Prolog in a .pl file use M-x prolog-mode, or put
;; this on its first line: % -*- mode: prolog -*-
(use-package prolog
  :ensure nil
  :mode ("\\.\\(pro\\|lgt\\)\\'" . prolog-mode)
  :init
  (setq prolog-system 'swi
        prolog-program-switches '((swi ("-G128M" "-T128M" "-L128M" "-O"))
                                  (t nil))
        prolog-electric-if-then-else-flag t))

;; (use-package erlang
;;   :if (file-directory-p "~/install/otp-2024-05-26")
;;   :ensure nil
;;   :load-path "~/install/otp-2024-05-26/lib/erlang/lib/tools-4.0/emacs"
;;   :init
;;   (setq erlang-root-dir "~/install/otp-2024-05-26")
;;   (setq exec-path (cons "~/install/otp-2024-05-26/bin" exec-path))
;;   :config (require 'erlang-start))

;; NOTE: verilog mode has its own set of keybinds.

(use-package markdown-mode
  :mode (("\\.\\(?:md\\|markdown\\|mkd\\|mdown\\|mkdn\\|mdwn\\)\\'" . markdown-mode)
         ("README\\.md\\'" . gfm-mode)))

(use-package protobuf-mode
  :mode "\\.proto\\'")

(use-package cmake-mode
  :mode ("CMakeLists\\.txt\\'" "\\.cmake\\'"))

;; Vendored: the MELPA version needs Emacs 30.1
(use-package bazel
  :ensure nil
  :demand t)

(provide 'sk-langs)
;;; sk-langs.el ends here
