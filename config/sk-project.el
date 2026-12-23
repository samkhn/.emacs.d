;;; sk-project.el --- Projects, building, language servers -*- lexical-binding: t; -*-

(use-package projectile
  :config (projectile-mode 1))

;; sk/howiwork
;; in the project root, I create a single build script
;; script is build.sh on Unix/POSIX and build.bat on Windows
;; this script invokes other scripts to configure, compile, debug and format
;; emacs searches for these scripts and sets compile to run found script

(defvar sk/build-script-name
  (if (string-equal system-type "windows-nt") "build.bat" "build.sh"))
(defvar sk/todo-file "TODO.org")

;; Both unbound until a build script or todo file is found
(defvar sk/build)
(defvar sk/todo)

(defun sk/set-build ()
  (interactive)
  (let ((build-root (locate-dominating-file "." sk/build-script-name)))
    (when build-root
      (cd build-root)
      (setq sk/build (concat build-root sk/build-script-name))))
  (if (not (boundp 'sk/build))
      (message "build script not found in path, ignoring...")
    (message "Found build script at at %s" sk/build)
    (setq compile-command sk/build)))
(add-hook 'prog-mode-hook 'sk/set-build)

(defun sk/set-todo ()
  (interactive)
  (let ((todo-root (locate-dominating-file "." sk/todo-file)))
    (when todo-root
      (setq sk/todo (concat todo-root sk/todo-file))))
  (if (not (boundp 'sk/todo))
      (message "todo file not found, ignoring...")))
(add-hook 'prog-mode-hook 'sk/set-todo)
(global-set-key (kbd "C-c t") (lambda () (interactive) (find-file sk/todo)))

(defun sk/ansi-colorize-buffer ()
  (let ((buffer-read-only nil))
    (ansi-color-apply-on-region (point-min) (point-max))))

(defun sk/compilation-hook ()
  (setq compilation-scroll-output nil)
  (make-local-variable 'truncate-lines)
  (setq truncate-lines nil)
  (setq compilation-error-screen-columns nil))

(use-package ansi-color
  :ensure nil
  :commands ansi-color-apply-on-region)

(use-package compile
  :ensure nil
  :bind (("C-c C-g" . compile)
         ("C-c g" . recompile))
  :hook ((compilation-filter . sk/ansi-colorize-buffer)
         (compilation-mode . sk/compilation-hook)))

(defun sk/eglot-quiet ()
  "Don't pop up documentation at the bottom, only show it with C-h ."
  (setq-local eldoc-display-functions '(eldoc-display-in-buffer)))

;; To start it automatically: (add-hook 'c-mode-hook 'eglot-ensure)
;; and the same for c++, zig, rust, go, python
(use-package eglot
  :ensure nil
  :defer t
  :init
  ;; performance optimizations
  (setq eglot-events-buffer-size 0)
  (setq eglot-sync-connect nil)
  (setq eglot-connect-timeout nil)
  (setq eglot-autoshutdown t)              ; stop servers when their last buffer closes
  (setq eglot-extend-to-xref t)            ; reuse the server in library files I jump to
  (setq eglot-ignored-server-capabilities
        '(:documentHighlightProvider       ; no request each time the cursor rests
          :inlayHintProvider               ; no inline type hints
          :documentOnTypeFormattingProvider))
  :hook (eglot-managed-mode . sk/eglot-quiet)
  :config
  (fset #'jsonrpc--log-event #'ignore)
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode) . ("ty" "server")))
  (add-to-list 'eglot-server-programs
               '((c-mode c-ts-mode c++-mode c++-ts-mode)
                 . ("clangd" "-j=4" "--background-index"
                    "--background-index-priority=low"
                    "--pch-storage=memory"))))

(provide 'sk-project)
;;; sk-project.el ends here
