;;; init.el --- Emacs configuration  -*- lexical-binding: t; -*-

;; ---------------------------------
;; -- macOS native-compile fix    --
;; ---------------------------------
;; The libgccjit bundled with Emacs.app guesses the macOS version from
;; the Darwin kernel version and gets it wrong since Apple's jump to
;; macOS 26 (Darwin 27 -> "18.0"), which clang rejects. Tell it the real
;; version. Background compiles inherit this from Emacs's environment.
(when (and (eq system-type 'darwin)
           (not (getenv "MACOSX_DEPLOYMENT_TARGET")))
  (let ((ver (car (split-string
                   (shell-command-to-string "sw_vers -productVersion") "\\."))))
    (when (string-match-p "\\`[0-9]+\\'" ver)
      (setenv "MACOSX_DEPLOYMENT_TARGET" (concat ver ".0")))))

;; ---------------------
;; -- Global Settings --
;; ---------------------
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; Keep M-x customize output out of this (version-controlled) file
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

(require 'dired-x)
(ido-mode t)
(recentf-mode 1)
(menu-bar-mode -1)
(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)
(setq inhibit-startup-message t)
(setq save-abbrevs nil)
(setq suggest-key-bindings t)
(setq vc-follow-symlinks t)

;; Show trailing whitespace in code and text buffers
(add-hook 'prog-mode-hook (lambda () (setq show-trailing-whitespace t)))
(add-hook 'text-mode-hook (lambda () (setq show-trailing-whitespace t)))

;; Scroll a line at a time and keep a few lines of context
;; (replaces the old smooth-scrolling.el)
(setq scroll-margin 3
      scroll-conservatively 101)
(when (fboundp 'pixel-scroll-precision-mode)
  (pixel-scroll-precision-mode 1))   ; smooth trackpad scrolling in the GUI

;; Line and column numbers in the mode line
(line-number-mode 1)
(column-number-mode 1)
;; Uncomment for line numbers in the margin of code buffers:
;; (add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; Highlight matching parentheses
(setq show-paren-delay 0)
(show-paren-mode 1)

;; Indentation: spaces, not tabs
(setq-default indent-tabs-mode nil)
(setq standard-indent 2)

;; Faces
(custom-set-faces
 '(default ((t (:height 120 :family "Monaco"))))
 '(diff-added ((t (:foreground "cyan"))))
 '(flymake-error ((((class color) (background light)) (:background "Red"))))
 '(font-lock-comment-face ((((class color) (min-colors 8) (background light)) (:foreground "red"))))
 '(highlight ((((class color) (min-colors 8)) (:background "white" :foreground "magenta"))))
 '(isearch ((((class color) (min-colors 8)) (:background "yellow" :foreground "black"))))
 '(region ((((class color) (min-colors 8)) (:background "white" :foreground "magenta"))))
 '(secondary-selection ((((class color) (min-colors 8)) (:background "gray" :foreground "cyan"))))
 '(show-paren-match ((((class color) (background light)) (:background "black"))))
 '(vertical-border ((t nil))))

;; ------------------
;; -- Key bindings --
;; ------------------
(load "defuns-config")
(global-set-key (kbd "C-x C-u") 'undo)
(global-set-key (kbd "M-=") 'align-equals)
(global-set-key (kbd "C-x C-m") 'execute-extended-command)
(global-set-key (kbd "C-c ;") 'comment-or-uncomment-region)
(global-set-key (kbd "M-n") 'next5)
(global-set-key (kbd "M-p") 'prev5)
(global-set-key (kbd "M-o") 'other-window)
(global-set-key (kbd "M-i") 'back-window)
(global-set-key (kbd "C-z") 'zap-to-char)
(global-set-key (kbd "C-h") 'backward-delete-char) ; help is still on F1
(global-set-key (kbd "M-d") 'delete-word)
(global-set-key (kbd "M-h") 'backward-delete-word)
(global-set-key (kbd "M-u") 'zap-to-char)
