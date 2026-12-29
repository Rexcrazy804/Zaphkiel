;; Global  -*- lexical-binding: t; -*-
(ffap-bindings)
(keymap-global-set "C-c r" 'recentf-open-files)
(keymap-global-set "C-c j" 'jj-diff)

; clipboard access. Typically handled by terminal
(keymap-global-set "C-S-V" 'clipboard-yank)
(keymap-global-set "C-S-C" 'clipboard-kill-ring-save)
(keymap-global-set "C-S-X" 'clipboard-kill-region)

;; Eglot
(with-eval-after-load 'eglot
  (keymap-set eglot-mode-map "C-c l r" #'eglot-rename)
  (keymap-set eglot-mode-map "C-c l a" #'eglot-code-actions)
  (keymap-set eglot-mode-map "C-c l f" #'eglot-format))

; Flymake
(with-eval-after-load 'flymake
  (keymap-set flymake-mode-map "M-n" #'flymake-goto-next-error)
  (keymap-set flymake-mode-map "M-p" #'flymake-goto-prev-error))

;; I do not like l and r for forward and backward when b and f is free
(with-eval-after-load 'help-mode
  (keymap-unset help-mode-map "l")
  (keymap-unset help-mode-map "r")
  (keymap-set help-mode-map "b" 'help-go-back)
  (keymap-set help-mode-map "f" 'help-go-forward))
