;;; sk-format.el --- Formatting buffers with external programs -*- lexical-binding: t; -*-

;; The `C-c f' bindings are next to each language, in sk-cc.el and sk-langs.el

(defun sk/format--call (formatter buf &optional args)
  "Format buf using formatter, called with the list of strings ARGS."
  (let ((dir default-directory)
        (err-file (make-temp-file "sk-format")))
    (unwind-protect
        (with-current-buffer (get-buffer-create "*Formatter*")
          (setq default-directory dir)
          (erase-buffer)
          (insert-buffer-substring buf)
          ;; Keep stderr apart so that warnings never end up in the code
          (if (eql 0 (apply #'call-process-region (point-min) (point-max)
                            formatter t (list t err-file) nil args))
              (progn (copy-to-buffer buf (point-min) (point-max))
                     (kill-buffer))
            (goto-char (point-max))
            (insert-file-contents err-file)
            (display-buffer (current-buffer))
            (error "%s failed, see *Formatter* buffer for details" formatter)))
      (delete-file err-file))))

(defun sk/format-buffer (formatter &rest args)
  "Format the current buffer using formatter.
Expect single program that works with stdin as formatter e.g. rustfmt or clang-format
ARGS are passed to formatter as command line arguments."
  (interactive)
  (unless (executable-find formatter)
    (error "Could not locate executable \"%s\"" formatter))
  (let ((cur-point (point))
        (cur-win-start (window-start)))
    (sk/format--call formatter (current-buffer) args)
    (goto-char cur-point)
    (set-window-start (selected-window) cur-win-start))
  (message "Formatted buffer with %s." formatter))

(defun sk/clang-format ()
  (interactive)
  (sk/format-buffer "clang-format"))

(defun sk/rust-format ()
  (interactive)
  (sk/format-buffer "rustfmt"))

(defun sk/golang-fmt ()
  (interactive)
  (sk/format-buffer "gofmt"))

(defun sk/python-fmt ()
  (interactive)
  (sk/format-buffer "yapf3"))

(defun sk/js-fmt ()
  (interactive)
  ;; --no: use the installed prettier, never download one
  (sk/format-buffer "npx" "--no" "--" "prettier" "--stdin-filepath"
                    (or buffer-file-name "buffer.js")))

(provide 'sk-format)
;;; sk-format.el ends here
