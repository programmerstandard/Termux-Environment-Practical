;; --- 1. Package Archives & use-package ---
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

;; --- 2. Basic Editor Settings for Termux ---
(setq inhibit-startup-message t) ; Disable startup screen
(menu-bar-mode -1) ; Hide menu bar to save terminal space
(global-display-line-numbers-mode t) ; Enable line numbers
(global-font-lock-mode t) ; Enable syntax highlighting
(xterm-mouse-mode 1)

;; --- 3. AUCTeX & RefTeX Configuration (.tex files) ---
(use-package tex
  :ensure auctex
  :init
  (setq TeX-auto-save t
        TeX-parse-self t
        TeX-PDF-mode t)
  (setq-default TeX-master nil)
  :config
  (add-hook 'LaTeX-mode-hook 'turn-on-reftex)
  (setq reftex-plug-into-AUCTeX t))

(use-package tex
  :ensure auctex
  :custom
  (TeX-engine 'default)                      ; 'default maps to pdfTeX / pdflatex
  (TeX-PDF-mode t)                           ; Compile directly to PDF (instead of DVI)
  (TeX-source-correlate-mode t)              ; Enable SyncTeX forward/inverse search
  (TeX-source-correlate-method 'synctex)
  (TeX-source-correlate-start-server t)      ; Start Emacs server for PDF inverse search
  (TeX-command-extra-options "-file-line-error") ; Cleaner error parsing for C-c `
  :hook
  (LaTeX-mode . (lambda ()
                  (push '("pdflatex-sync" "pdflatex -synctex=1 -interaction=nonstopmode %t"
                          TeX-run-TeX nil t :help "Run pdflatex with SyncTeX")
                        TeX-command-list))))
