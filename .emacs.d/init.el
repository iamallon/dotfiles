;; -*- lexical-binding: t; -*-
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)
(add-to-list 'default-frame-alist '(font . "IBM Plex Mono-18:weight=medium"))
(add-to-list 'default-frame-alist '(alpha-background . 85))
(add-to-list 'default-frame-alist '(fullscreen . maximized))

;; Make sure dabbrev is loaded eagerly
;; so that completions work without
;; needing to run completion-at-point.
(require 'dabbrev)
(setq dabbrev-case-fold-search nil)
(add-hook 'completion-at-point-functions  #'dabbrev-capf)

;; Make sure completion-preview is loaded eagerly
;; so that we do not get errors on keymap-set.
(require 'completion-preview)
(setq completion-preview-minimum-symbol-length 2)
(keymap-set completion-preview-active-mode-map "M-n" #'completion-preview-next-candidate)
(keymap-set completion-preview-active-mode-map "M-p" #'completion-preview-prev-candidate)
(global-completion-preview-mode 1)

;; Make sure minibuffer completion is loaded eagerly
;; so that we do not get errors on keymap-set.
(require 'icomplete)
(keymap-set icomplete-minibuffer-map "TAB" #'icomplete-force-complete)
(keymap-set icomplete-minibuffer-map "M-n" #'icomplete-forward-completions)
(keymap-set icomplete-minibuffer-map "M-p" #'icomplete-backward-completions)
(fido-mode 1)

;; Make sure savehist is loaded eagerly
;; so we can restore last compile-command
;; or kill-ring that is saved in history.
(require 'savehist)
(add-to-list 'savehist-additional-variables 'compile-command)
(add-to-list 'savehist-additional-variables 'kill-ring)
(savehist-mode 1)

(global-auto-revert-mode 1)
(global-display-line-numbers-mode 1)
(delete-selection-mode 1)
(electric-pair-mode 1)
(editorconfig-mode 1)
(etags-regen-mode 1)
(save-place-mode 1)
(show-paren-mode 1)
(column-number-mode 1)

(global-unset-key (kbd "<left>"))
(global-unset-key (kbd "<right>"))
(global-unset-key (kbd "<up>"))
(global-unset-key (kbd "<down>"))

(setq inhibit-splash-screen t)
(setq auto-save-default nil)
(setq make-backup-files nil)
(setq use-short-answers t)
(setq-default show-trailing-whitespace t)

(add-hook 'before-save-hook #'delete-trailing-whitespace)

(setq grep-command "rg -nHS --no-heading \"$(git rev-parse --show-toplevel 2>/dev/null || pwd)\" -e ")
(setq grep-use-null-device nil)
(global-set-key (kbd "C-x C-g") 'grep)

(hide-ifdef-mode 1)
(add-hook 'prog-mode-hook #'hide-ifdef-mode)
(setq hide-ifdef-initially t)

(setq treesit-language-source-alist
      '((bash "https://github.com/tree-sitter/tree-sitter-bash")
	(go-mod "https://github.com/camdencheek/tree-sitter-go-mod")
	(go "https://github.com/tree-sitter/tree-sitter-go")))

(setq c-default-style
      '((java-mode . "java")
	(awk-mode . "awk")
	(other . "linux")))

(add-to-list 'same-window-buffer-names "*compilation*")
(setq compilation-scroll-output 'first-error)
(setq compilation-ask-about-save nil)

(add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")
(load-theme 'naysayer t)

(add-to-list 'auto-mode-alist '("\\.go\\'" . go-ts-mode))
(add-to-list 'auto-mode-alist '("\\.mod\\'" . go-mod-ts-mode))
(add-to-list 'auto-mode-alist '("\\.sh\\'" . bash-ts-mode))
