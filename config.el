;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
(setq doom-font (font-spec :family "Fira Code" :size 13.0 :weight 'semi-light)
      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 14.0))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-zenburn)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

(setq delete-by-moving-to-trash t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory (expand-file-name "~/Notes"))
(setq org-agenda-files (expand-file-name "agenda_files" org-directory))

(when (not org-directory)
  (mkdir org-directory))

(setq holiday-general-holidays nil)
(setq holiday-hebrew-holidays nil)
(setq holiday-bahai-holidays nil)
(setq holiday-islamic-holidays nil)
(setq holiday-christian-holidays nil)

(after! calendar
  (setq calendar-chinese-all-holidays-flag t
        calendar-date-display-form calendar-european-date-display-form
        diary-date-forms diary-european-date-forms))

(setq gnus-init-file "~/.config/doom/gnus.el")

(after! project
  (setq project-vc-extra-root-markers '(".poject.el")))

(setq org-modules '(ol-bbdb
                    ol-bibtex
                    org-crypt
                    ol-docview
                    ol-doi
                    ol-eww
                    ol-gnus
                    org-habit
                    org-id
                    ol-info
                    org-inlinetask
                    ol-irc
                    ol-mhe
                    org-protocol
                    ol-rmail
                    org-tempo
                    ol-w3m))
(setq org-export-backends '(md
                            ascii
                            html
                            icalendar
                            latex
                            odt
                            org))

(after! ispell
  (setq ispell-dictionary "en_GB"))

(after! ob-hledger
  (add-to-list 'org-src-lang-modes '("hledger" . ledger)))

(after! browse-url
  (setq browse-url-handlers '(("." . browse-url-firefox))))

(add-hook! python-base-mode #'eglot-ensure)

(after! org
  (setq org-log-into-drawer t)
  (setq org-format-latex-options
        (plist-put org-format-latex-options :scale 2.0)))

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
(map! (:when (modulep! :config default)
        :desc "Jump to a character"               "C-:"        #'avy-goto-char-2
        :desc "Go to a line by avy"               "M-g g"      #'avy-goto-line)

      (:when (modulep! :checkers syntax)
        :desc "Go to the previous error"          "M-p"          #'flycheck-previous-error
        :desc "Go to the next error"              "M-n"          #'flycheck-next-error
        :desc "Go to the previous flymake error"  "M-P"          #'flymake-goto-prev-error
        :desc "Go to the next flymake error"      "M-N"          #'flymake-goto-next-error)

      :desc "Swiper"                              "C-s"          #'swiper

      (:when (modulep! :ui tabs)
        :desc "Tab backward"                    "C-<prior>"    #'centaur-tabs-backward
        :desc "Move tab to the left"            "C-S-<prior>"  #'centaur-tabs-move-current-tab-to-left
        :desc "Tab forward"                     "C-<next>"     #'centaur-tabs-forward
        :desc "Move tab to the right"           "C-S-<next>"   #'centaur-tabs-move-current-tab-to-right)

      (:when (modulep! :lang racket)
        :after racket-mode
        :map racket-smart-open-bracket-mode-map
        :desc "Smart open bracket"              "C-0"            #'racket-smart-open-bracket)

      (:when (modulep! :term vterm)
        :map vterm-mode-map
        :desc ""                                "C-]"            #'vterm-copy-mode)

      (:when (modulep! :emacs dired +dirvish)
        :after dirvish
        :map dirvish-mode-map
        "a"    #'dirvish-quick-access
        "f"    #'dirvish-file-info-menu
        "y"    #'dirvish-yank-menu
        "N"    #'dirvish-narrow
        "["    #'dirvish-history-last
        "h"    #'dirvish-history-jump   ; remapped `describe-mode'
        "s"    #'dirvish-quicksort      ; remapped `dired-sort-toggle-or-edit'
        "v"    #'dirvish-vc-menu        ; remapped `dired-view-file'
        "TAB"  #'dirvish-subtree-toggle
        "M-f"  #'dirvish-history-go-forward
        "M-b"  #'dirvish-history-go-backward
        "M-l"  #'dirvish-ls-switches-menu
        "M-m"  #'dirvish-mark-menu
        "M-t"  #'dirvish-layout-toggle
        "M-c"  #'dirvish-setup-menu
        "M-e"  #'dirvish-emerge-menu
        "M-j"  #'dirvish-fd-jump)

      (:when (modulep! :editor multiple-cursors)
        "C->"  #'mc/mark-next-like-this
        "C-<"  #'mc/mark-previous-like-this))

(map! :leader
      :desc "Resume the last avy action"        "C-j"        #'avy-resume
      :desc "Toggle repeat mode"                "r"          #'repeat-mode

      (:after consult
       :prefix "s"
       :desc "Consult flycheck errors"          "!"        #'consult-flycheck
       :desc "Consult the outline"              "g"        #'consult-outline)

      (:prefix ("l" . "<localleader>")
               (:after org-transclusion
                :map org-mode-map
                :desc "Remove a transclusion"           "L r"  #'org-transclusion-remove
                :desc "Add a transclusion"              "L a"  #'org-transclusion-add
                :desc "Source file of a transclusion"   "L s"  #'org-transclusion-open-source
                :desc "Transclusion from a link"        "L l"  #'org-transclusion-make-from-link
                :desc "Org Transclusion mode"           "L t"  #'org-transclusion-mode))

      (:when (modulep! :editor multiple-cursors)
        "C-<"  #'mc/mark-all-like-this))

(use-package! org-noter
  :defer
  :custom
  ((org-noter-notes-search-path '("~/Notes/noter"))))

(use-package! citar-embark
  :after (citar embark)
  :config (citar-embark-mode))

(use-package! citar-org-roam
  :after (citar org-roam)
  :config (citar-org-roam-mode))

(use-package! org-roam
  :defer
  :custom
  ((org-roam-directory (expand-file-name "roam" org-directory))
   (org-roam-dailies-directory "private/daily/")
   (org-roam-capture-templates
    '(("m" "main" plain "%?"
       :if-new
       (file+head
        "public/main/${slug}.org" "#+title: ${title}\n")
       :immediate-finish t
       :unnarrowed t)
      ("r" "reference" plain "%?"
       :if-new
       (file+head
        "public/reference/${slug}.org" "#+title: ${title}\n#+filetags: :reference:\n")
       :immediate-finish t
       :unnarrowed t)
      ("p" "project" plain "%?"
       :if-new
       (file+head
        "public/project/${slug}.org" "#+title: ${title}\n#+filetags: :project:\n")
       :immediate-finish t
       :unnarrowed t)
      ("b" "Templates for private stuff")
      ("bm" "private main" plain "%?"
       :if-new
       (file+head
        "private/main/${slug}.org" "#+title: ${title}\n")
       :immediate-finish t
       :unnarrowed t)
      ("bp" "private project" plain "%?"
       :if-new
       (file+head
        "private/project/${slug}.org" "#+title: ${title}\n#+filetags: :project:\n")
       :immediate-finish t
       :unnarrowed t)))
   (org-roam-dailies-capture-templates
    '(("d" "default" entry "* %?" :target
       (file+head "%<%Y>/%<%Y-%m-%d>.org" "#+title: %<%Y-%m-%d>\n")))))
  :config
  (progn (require 'org-roam-protocol)
         (require 'org-roam-export)
         (org-roam-db-autosync-mode)))

(use-package! neocaml)
(use-package! ocaml-eglot
  :after neocaml
  :hook
  ((neocaml-base-mode . ocaml-eglot-mode)
   (ocaml-eglot-mode . eglot-ensure)))

(use-package! org-transclusion
  :after org
  :custom
  ((org-transclusion-extensions '(org-transclusion-src-lines
                                  org-transclusion-font-lock
                                  org-transclusion-indent-mode)))
  :config
  (progn (set-face-attribute 'org-transclusion-fringe
                             nil
                             :foreground (doom-color 'orange)
                             :background (doom-color 'orange))
         (set-face-attribute 'org-transclusion-source-fringe
                             nil
                             :foreground (doom-color 'green)
                             :background (doom-color 'green))))

(use-package! vlf
  :init (require 'vlf-setup))

(use-package! super-save
  :custom ((auto-save-default nil)
           (super-save-auto-save-when-idle t)
           (super-save-all-buffers t)
           (super-save-triggers
            '(ace-window
              treemacs-select-window
              switch-to-buffer
              consult-buffer
              other-window
              other-frame
              other-window-prefix
              other-frame-prefix
              windmove-up
              windmove-down
              windmove-left
              windmove-right
              next-buffer
              previous-buffer
              centaur-tabs-forward
              centaur-tabs-backward
              magit-status))
           (super-save-hook-triggers
            '(find-file-hook
              mouse-leave-buffer-hook
              focus-out-hook)))
  :config (super-save-mode 1))

(use-package! orderless
  :defer
  :config
  (orderless-define-completion-style +orderless-with-initialism
    (orderless-matching-styles '(orderless-initialism orderless-literal orderless-regexp)))
  (setq completion-category-defaults nil
        completion-category-overrides '((file (styles +orderless-with-initialism partial-completion))
                                        (command (styles +orderless-with-initialism partial-completion))
                                        (variable (styles +orderless-with-initialism partial-completion))
                                        (symbol (styles +orderless-with-initialism partial-completion)))))

(use-package! ghostel)

(use-package! crdt
  :config
  (setq crdt-use-tuntox 'confirm))

(use-package! citar
  :defer
  :after org
  :custom
  ((org-cite-global-bibliography '("~/Notes/roam/public/reference/references.bib"))
   (citar-bibliography org-cite-global-bibliography)
   (org-cite-insert-processor 'citar)
   (org-cite-follow-processor 'citar)
   (org-cite-activate-processor 'citar)))

(use-package! ledger-mode
  :config (progn
            (add-to-list
             'auto-mode-alist
             '("\\.\\(h?ledger\\|journal\\|j\\)$" . ledger-mode)))
  :custom ((ledger-binary-path "hledger")
           (ledger-init-file-name nil)
           (ledger-mode-should-check-version nil)
           (ledger-post-amount-alignment-column 64)))

(use-package! piem
  :defer
  :custom
  ((piem-inboxes '("lkml"
                   :url "https://lore.kernel.org/lkml/"
                   :address "linux-kernel@vger.kernel.org"
                   :listid "linux-kernel.vger.kernel.org"))))

(use-package! racket-mode
  :defer
  :config
  (keymap-unset racket-smart-open-bracket-mode-map "[" 'remove)
  :hook
  ((racket-mode . racket-smart-open-bracket-mode)))

(use-package! flycheck
  :hook ((after-init . global-flycheck-annotate-mode))
  :config
  (global-flycheck-eglot-mode 1))

(after! eglot
  (set-eglot-client! '((typescript-mode :language-id "typescript")
                       (typescript-ts-mode :language-id "typescript")
                       (tsx-ts-mode :language-id "typescriptreact"))
                     '("rass" "ts")
                     '("typescript-language-server" "--stdio")))

(use-package! apheleia
  :custom
  ((apheleia-remote-algorithm 'remote)))

(use-package! ob-sagemath
  :after org
  :config
  (setq org-babel-default-header-args:sage '((:session . t)
                                             (:results . "output"))))

(use-package! indent-bars
  :config
  (setq
   indent-bars-pattern "."
   indent-bars-width-frac 0.3
   indent-bars-pad-frac 0.35
   indent-bars-color-by-depth nil
   indent-bars-highlight-current-depth '(:face default :blend 0.35)))

(use-package! msgpack)

(defconst const-usr-bin "/usr/bin")
(defconst const-elvish  "elvish")
(after! vterm
  (when (file-exists-p! const-elvish const-usr-bin)
    (setq vterm-shell (expand-file-name const-elvish const-usr-bin))))

(use-package! tramp-rpc)
(setq vterm-tramp-shells
      '(("ssh" login-shell)
        ("scp" login-shell)
        ("docker" "/bin/sh")
        ("rpc" login-shell)))

(use-package! windresize)

(use-package! auto-dark
  :defer t
  :init
  ;; Configure themes
  (setq! auto-dark-themes '((doom-nord-aurora) (doom-nord-light)))
  ;; Disable doom's theme loading mechanism (just to make sure)
  (setq! doom-theme nil)
  ;; Declare that all themes are safe to load.
  ;; Be aware that setting this variable may have security implications if you
  ;; get tricked into loading untrusted themes (via auto-dark-mode or manually).
  ;; See the documentation of custom-safe-themes for details.
  ;; (setq! custom-safe-themes t)
  ;; Enable auto-dark-mode at the right point in time.
  ;; This is inspired by doom-ui.el. Using server-after-make-frame-hook avoids
  ;; issues with an early start of the emacs daemon using systemd, which causes
  ;; problems with the DBus connection that auto-dark mode relies upon.
  (defun eed/auto-dark-init-h ()
    (auto-dark-mode)
    (remove-hook 'server-after-make-frame-hook #'eed/auto-dark-init-h)
    (remove-hook 'after-init-hook #'eed/auto-dark-init-h))
  (let ((hook (if (daemonp)
                  'server-after-make-frame-hook
                'after-init-hook)))
    ;; Depth -95 puts this before doom-init-theme-h, which sounds like a good
    ;; idea, if only for performance reasons.
    (add-hook hook #'eed/auto-dark-init-h -95)))

(use-package! envrc
  :config
  (progn (setq envrc-supported-tramp-methods '("ssh" "sshx"))
         (setq envrc-remote t)))

(load (expand-file-name "tramp.el" doom-user-dir))
