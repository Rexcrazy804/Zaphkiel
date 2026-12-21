;; disable unwanted ui components  -*- lexical-binding: t; -*-
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

;; disable annoyances
(setq ring-bell-function 'ignore)
(setq inhibit-startup-screen t)

;; set theme
(load-theme 'leuven-dark t)
(set-frame-font "CaskaydiaMono NF-12:antialias=subpixel" nil t t)
; ensure transparent background for emacs nw
(unless (display-graphic-p)
  (set-face-attribute 'default nil :background "unspecified-bg"))

;; set global paths for files that typically clutter cwd / .config/emacs
(defconst +emacs-cache-dir+ (format "/home/%s/.cache/emacs/" user-login-name))
(defun make-cachedir (dirname)
  "creates a cachedir and returns its full apth"
  (let ((cachedir (concat +emacs-cache-dir+ dirname)))
    (files--ensure-directory cachedir)
    cachedir))

(setq backup-directory-alist `(("." . ,(make-cachedir "backups"))))
(setq auto-save-list-file-prefix (format "%s/.saves-" (make-cachedir "auto-save-list")))
(setq auto-save-file-name-transforms `((".*" ,(make-cachedir "saves") t)))
(setq lock-file-name-transforms `((".*" ,(make-cachedir "lockfiles") t)))
(setq custom-file (concat +emacs-cache-dir+ "custom.el"))
(load custom-file)

;; enable features for nicer mini buffer experience
(setq minibuffer-visible-completions t)
(setq completions-detailed t)
(setq completions-group t)
(setq completion-auto-select 'second-tab)
(setq completion-eager-update t)
(setq completion-styles '(basic emacs22 flex))
(setq tab-always-indent 'complete)
(setq read-buffer-completion-ignore-case t)
(setq read-file-name-completion-ignore-case t)

;; set buffer defaults
(setq-default display-line-numbers-type 'relative)
(setq-default select-enable-clipboard nil)
(setq-default indent-tabs-mode nil)
(setq-default truncate-lines t)
(setq-default explicit-shell-file-name "/run/current-system/sw/bin/bash") ; fish kinda sucks when used within emacs
(setq-default eldoc-echo-area-use-multiline-p nil)

;; major mode remaps
(add-to-list 'major-mode-remap-alist '(nix-mode . nix-ts-mode))

;; enable global modes
(global-display-line-numbers-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(delete-selection-mode 1)
(which-key-mode 1)

;; eglot configuration
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((nix-mode nix-ts-mode) . ("nib" "lsp"))))

;; hooks for lispy files
(add-hook 'emacs-lisp-mode-hook #'paredit-mode)
(add-hook 'slime-mode-hook #'paredit-mode)

;; direnv / envrc hook
(add-hook 'after-init-hook 'envrc-global-mode)

;; eglot hooks
(add-hook 'nix-mode-hook #'eglot-ensure)
(add-hook 'nix-ts-mode-hook #'eglot-ensure)

;; emacs client hooks
(add-hook 'server-after-make-frame-hook
          (lambda ()
            ;; there is a need to redo this one new emacsclient frames
            (unless (display-graphic-p)
              (set-face-attribute 'default nil :background "unspecified-bg"))))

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
(ffap-bindings)
(keymap-global-set "C-c r" 'recentf-open-files)
(keymap-global-set "C-c j" 'jj-diff)
; eglot
(with-eval-after-load 'eglot
  (keymap-set eglot-mode-map "C-c l r" #'eglot-rename)
  (keymap-set eglot-mode-map "C-c l a" #'eglot-code-actions)
  (keymap-set eglot-mode-map "C-c l f" #'eglot-format))
; flymake
(with-eval-after-load 'flymake
  (keymap-set flymake-mode-map "M-n" #'flymake-goto-next-error)
  (keymap-set flymake-mode-map "M-p" #'flymake-goto-prev-error))
; clipboard access. Typically handled by terminal
(keymap-global-set "C-S-V" 'clipboard-yank)
(keymap-global-set "C-S-C" 'clipboard-kill-ring-save)
(keymap-global-set "C-S-X" 'clipboard-kill-region)
