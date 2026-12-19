;; disable unwanted ui components  -*- lexical-binding: t; -*-
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

;; set theme
(load-theme 'leuven-dark t)
(unless (display-graphic-p) ; ensure transparent background for emacs nw
  (set-face-attribute 'default nil :background "unspecified-bg"))

;; set global paths for files that typically clutter cwd / .config/emacs
(setq backup-directory-alist `(("." . ,(format "/home/%s/.cache/emacs/backups" user-login-name))))
(setq auto-save-list-file-prefix (format "/home/%s/.cache/emacs/auto-save-list/.saves-" user-login-name))
(setq auto-save-file-name-transforms `((".*" ,(format "/home/%s/.cache/emacs/saves/" user-login-name) t)))
(setq lock-file-name-transforms `((".*" ,(format "/home/%s/.cache/emacs/lockfiles/" user-login-name) t)))

;; enable features for nicer mini buffer experience
(setq minibuffer-visible-completions t)
(setq completions-detailed t)
(setq completions-group t)
(setq completion-auto-select 'second-tab)
(setq completion-eager-update t)
(setq completion-styles '(basic emacs22 flex))
(setq tab-always-indent 'complete)
(setq read-buffer-completion-ignore-case t)

;; set buffer defaults
(setq-default display-line-numbers-type 'relative)
(setq-default select-enable-clipboard nil)
(setq-default indent-tabs-mode nil)
(setq-default truncate-lines t)

;; enable global modes
(global-display-line-numbers-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(delete-selection-mode 1)
(which-key-mode 1)
(global-completion-preview-mode 1)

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
  "find expression in the current working directory"
  (interactive "sExpression: ")
  (let* ((buf-file (buffer-file-name))
	 (dir (if (null buf-file)
		  default-directory
		(locate-dominating-file buf-file ".git"))))
    (compile (format "rg --ignore-case --no-heading -n '%s' %s" expr dir))))

(defun find-git-files (expr)
  "find git files in the current git directory"
  (interactive "sExpression: ")
  (compile (format "jj file list --template 'self.path().absolute() ++ \":0:\\n\"' | rg --ignore-case '%s'" expr)))

(defun nixos-rebuild (sub-command)
  "invoke nixos rebuild with the given subcommand"
  (interactive (list (read-string "Subcommand: " "switch")))
  (compile (format "nixos-rebuild \"%s\" --flake ~/nixos --sudo" sub-command)))

;; Keybindings
(windmove-default-keybindings)
(global-set-key (kbd "C-x M-w") 'find-in-files)
(global-set-key (kbd "C-x M-f") 'find-git-files)
(global-set-key (kbd "C-x C-r") 'recentf-open-files)
