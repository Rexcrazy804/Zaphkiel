;; disable unwanted ui components  -*- lexical-binding: nil; -*-
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

;; set theme
(load-theme 'leuven-dark t)
(unless (display-graphic-p) ; ensure transparent background for emacs nw
  (set-face-attribute 'default nil :background "unspecified-bg"))

;; set global paths for files that typically clutter cwd / .config/emacs
(setq backup-directory-alist `(("." . "/home/rexies/.cache/emacs/backups")))
(setq auto-save-list-file-prefix "/home/rexies/.cache/emacs/auto-save-list/.saves-")
(setq auto-save-file-name-transforms `((".*" "/home/rexies/.cache/emacs/saves/" t)))
(setq lock-file-name-transforms `((".*" "/home/rexies/.cache/emacs/lockfiles/" t)))

;; set buffer defaults
(setq-default display-line-numbers-type 'relative)

;; enable global modes
(global-display-line-numbers-mode 1)

;; hooks for lispy files
(add-hook 'emacs-lisp-mode-hook #'paredit-mode)
(add-hook 'slime-mode-hook #'paredit-mode)

;; auto load slime when opening lisp files
(add-hook 'slime-mode-hook
	  (lambda ()
	    (unless (slime-connected-p)
	      (setq inferior-lisp-program (or (executable-find "sbcl")
					      (user-error "sbcl executable not found in PATH.")))
	      (save-excursion (slime)))))

;; Utility Functions
(defun find-in-files (expr)
  "a function to find expression in the current working directory"
  (interactive "sExpression: ")
  (compile (format "grep -rn \"%s\" --exclude-dir={.jj,.git}" expr)))

(defun nixos-rebuild (sub-command)
  "a function to invoke nixos rebuild with the given subcommand"
  (interactive (list (read-string "Subcommand: " "switch")))
    (compile (format "nixos-rebuild \"%s\" --flake ~/nixos --sudo" sub-command)))
