;;; sk-cc.el --- C, C++ and their relatives -*- lexical-binding: t; -*-

(use-package google-c-style
  :commands (google-set-c-style google-make-newline-indent))

(defun c-lineup-arglist-tabs-only (ignored)
  "Line up argument lists by tabs, not spaces"
  (let* ((anchor (c-langelem-pos c-syntactic-element))
         (column (c-langelem-2nd-pos c-syntactic-element))
         (offset (- (1+ column) anchor))
         (steps (floor offset c-basic-offset)))
    (* (max steps 1)
       c-basic-offset)))

;; LLVM coding style guidelines in emacs
;; Maintainer: LLVM Team, http://llvm.org/
(defun llvm-lineup-statement (langelem)
  (let ((in-assign (c-lineup-assignments langelem)))
    (if (not in-assign)
        '++
      (aset in-assign 0
            (+ (aref in-assign 0)
               (* 2 c-basic-offset)))
      in-assign)))

;; Add a cc-mode style for editing LLVM C and C++ code
(c-add-style "llvm.org"
	     '("gnu"
	       (fill-column . 80)
	       (c++-indent-level . 2)
	       (c-basic-offset . 2)
	       (indent-tabs-mode . nil)
	       (c-offsets-alist . ((arglist-intro . ++)
				   (innamespace . 0)
				   (member-init-intro . ++)
				   (statement-cont . llvm-lineup-statement)))))

(c-add-style "linux-tabs-only"
	     '("linux" (c-offsets-alist
			(arglist-cont-nonempty
			 c-lineup-gcc-asm-reg
			 c-lineup-arglist-tabs-only))))

;; LLVM style for files with llvm in their path, Google style for the rest
(defun sk/c++-style ()
  (google-make-newline-indent)
  (if (and buffer-file-name
           (let ((case-fold-search t))
             (string-match-p "llvm" buffer-file-name)))
      (c-set-style "llvm.org")
    (google-set-c-style)))
(add-hook 'c++-mode-hook 'sk/c++-style)

;; Hooks added last run first
(add-hook 'c-mode-hook
	  (lambda ()
	    (c-set-style "linux-tabs-only")))
(add-hook 'c-mode-hook
          (lambda ()
            (let ((filename (buffer-file-name)))
              (when (and filename
			 (or (string-match "kernel" filename)
			     (string-match "linux" filename)))
                (setq indent-tabs-mode t)
                (c-set-style "linux-tabs-only")))))

(use-package cc-mode
  :ensure nil
  :defer t
  :bind (:map c-mode-base-map ("C-c f" . sk/clang-format)))

(use-package cuda-mode
  :mode "\\.cu[h]?\\'")

;; Vendored
(use-package carbon-mode
  :ensure nil
  :mode "\\.carbon\\'")

(use-package llvm-mode
  :ensure nil
  :mode "\\.ll\\'")

(use-package tablegen-mode
  :ensure nil
  :mode "\\.td\\'")

(provide 'sk-cc)
;;; sk-cc.el ends here
