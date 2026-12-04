;;; defuns-config.el --- Helper commands  -*- lexical-binding: t; -*-

(defun next5 ()
  (interactive)
  (forward-line 5))

(defun prev5 ()
  (interactive)
  (forward-line -5))

(defun delete-word (arg)
  "Delete characters forward until encountering the end of a word.
With argument, do this that many times.  Unlike `kill-word', the
text is not saved to the kill ring."
  (interactive "p")
  (delete-region (point) (progn (forward-word arg) (point))))

(defun backward-delete-word (arg)
  "Delete characters backward until encountering the end of a word.
With argument, do this that many times.
http://www.emacswiki.org/emacs/BackwardDeleteWord"
  (interactive "p")
  (delete-word (- arg)))

(defun back-window ()
  (interactive)
  (other-window -1))

(defun align-equals (beg end)
  "Align the `=' signs in the region."
  (interactive "r")
  (align-regexp beg end "\\(\\s-*\\)=" 1 1 nil))

(defun whitespace-cleanup-all ()
  (interactive)
  (setq indent-tabs-mode nil)
  (whitespace-cleanup))

(defun whitespace-clean-and-compile ()
  "Clean up whitespace, then run `compile-command' for this mode."
  (interactive)
  (whitespace-cleanup-all)
  (compile compile-command))

(provide 'defuns-config)
;;; defuns-config.el ends here
