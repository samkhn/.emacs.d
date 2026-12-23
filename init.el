;;; init.el --- Samiurs Emacs Config -*- lexical-binding: t; -*-

;; This file only sets up packages and loads the files in config/:
;;   config/   my configuration, one file per topic
;;   vendor/   packages that can't be installed from ELPA
;;   elpa/     installed packages (not in git, reinstalled when missing)

(setq debug-on-error t)
(setq warning-minimum-level :emergency)

;; Performance hacks lol
(setq gc-cons-threshold (* 1024 1024 1024))
(setq jit-lock-defer-time 0.05)
(setq read-process-output-max (* 1024 1024))
(setq process-adaptive-read-buffering nil)
(setq fast-but-imprecise-scrolling t)
(setq redisplay-skip-fontification-on-input t)
(setq inhibit-compacting-font-caches t)
(setq idle-update-delay 1.0)
(setq package-native-compile t)

;; Packages

(require 'package)
(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))
;; Prefer GNU/NonGNU releases, MELPA is for what they don't have
(setq package-archive-priorities '(("gnu" . 3) ("nongnu" . 2) ("melpa" . 1)))

;; package.el records the packages I asked for in here
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror 'nomessage)

;; Install missing packages. Built-in and vendored ones need `:ensure nil'
(require 'use-package)
(setq use-package-always-ensure t)

;; Collect garbage when idle instead of while typing
(use-package gcmh
  :init
  (setq gcmh-high-cons-threshold (* 1024 1024 1024))
  ;; Wait 20 times as long as the last collection took
  (setq gcmh-idle-delay 'auto)
  (setq gcmh-auto-idle-delay-factor 20)
  :config (gcmh-mode 1))

;; Configuration

(add-to-list 'load-path (expand-file-name "vendor" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "config" user-emacs-directory))

(require 'sk-editing)
(require 'sk-completion)
(require 'sk-project)
(require 'sk-search)
(require 'sk-format)
(require 'sk-cc)
(require 'sk-langs)
(require 'sk-ai)
(require 'sk-ui)
