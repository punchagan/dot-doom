  ;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

  ;;; DONOT EDIT THIS FILE DIRECTLY
  ;;; Generated from doom.org using org-babel-tangle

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
  ;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
  ;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
  ;;
  ;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
  ;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
  ;; refresh your font settings. If Emacs still can't find your font, it likely
  ;; wasn't installed correctly. Font issues are rarely Doom issues!

  ;; There are two ways to load a theme. Both assume the theme is installed and
  ;; available. You can either set `doom-theme' or manually load a theme with the
  ;; `load-theme' function. This is the default:
  ;; (setq doom-theme 'doom-one)

  ;; This determines the style of line numbers in effect. If set to `nil', line
  ;; numbers are disabled. For relative line numbers, set this to `relative'.
  ;; (setq display-line-numbers-type t)

  ;; If you use `org' and don't want your org files in the default location below,
  ;; change `org-directory'. It must be set before org loads!
  ;; (setq org-directory "~/org/")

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

  (defun pc/tangle-doom-org (&optional arg)
    "Tangle the file to update doom config files."
    (interactive "P")
    (let* ((time (current-time))
           (org-src-preserve-indentation t)
           (org-babel-tangle-comment-format-beg "%source-name starts here"))
      (when current-prefix-arg
        ;; Make and load init.el
        (org-babel-tangle)
        ;; Acknowledgement
        (message
         "Tangled config.el,init.el,packages.el, … %.06f seconds."
         (float-time (time-since time))))))

  (setq user-full-name    "Puneeth Chaganti"
        user-mail-address "punchagan@muse-amuse.in")

  (pcase (system-name)
    ("haalbai" (setq pc/code-directory "~/code/"))
    ("chandrahara" (setq pc/code-directory "~/software/")))

  (after! auth-source
          (setq auth-sources '("~/.authinfo.gpg")))

  (defun pc/get-random-quote ()
    (require 'json)
    (let ((json-array-type 'list)
          (quotes-file (expand-file-name "quotes.json" user-emacs-directory)))
      (when (file-exists-p quotes-file)
        (let* ((quotes (json-read-file quotes-file))
               (n (random (length quotes)))
               (q (nth n quotes))
               (text (cdr (assoc 'body q)))
               (source (cdr (assoc 'source q))))
          (format "%s — %s" text source)))))

  (unless (boundp 'pc/quotes-timer)
    (setq pc/quotes-timer
          (run-with-idle-timer
           300
           'repeat-forever
           (lambda () (message (pc/get-random-quote))))))

  ;; No startup message
  (setq inhibit-startup-message t)

  (setq-default
   initial-scratch-message
   (format ";; Happy hacking, %s - Emacs ♥ you!\n\n" user-login-name))

  ;; No tool-bar, menu-bar and scroll-bar
  (tool-bar-mode   -1)
  (menu-bar-mode   -1)
  (scroll-bar-mode -1)

  ;; More prominent window divider
  (window-divider-mode 1)

  ;; Basic preferences (taken from purcell)
  (setq-default
   bookmark-default-file (expand-file-name ".bookmarks.el" user-emacs-directory)
   buffers-menu-max-size 30
   case-fold-search t
   column-number-mode t
   confirm-kill-emacs nil
   indent-tabs-mode nil
   create-lockfiles nil
   auto-save-default nil
   mouse-yank-at-point t
   save-interprogram-paste-before-kill t
   scroll-preserve-screen-position 'always
   set-mark-command-repeat-pop t
   tooltip-delay 1.5
   truncate-lines nil
   truncate-partial-width-windows nil)

  (add-hook 'after-init-hook 'delete-selection-mode)

  (add-hook 'after-init-hook 'global-auto-revert-mode)
  (setq global-auto-revert-non-file-buffers t
        auto-revert-verbose nil)

  (add-hook 'after-init-hook 'transient-mark-mode)

;; change all prompts to y or n
(fset 'yes-or-no-p 'y-or-n-p)

;; Enable all ‘possibly confusing commands’ such as helpful but
;; initially-worrisome “narrow-to-region”, C-x n n.
(setq-default disabled-command-function nil)

  (set-default-coding-systems 'utf-8-unix)

  ;; Don't prompt to confirm theme safety. This avoids problems with
  ;; first-time startup on Emacs > 26.3.
  (setq custom-safe-themes t)

(setq doom-theme 'leuven)

(defun pc/load-theme (theme)
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme theme t)
  (setq doom-theme theme))

(defun pc/day-theme ()
  (interactive)
  (pc/load-theme 'leuven))

(defun pc/night-theme ()
  (interactive)
  (pc/load-theme 'leuven-dark))

  (when (boundp 'display-fill-column-indicator)
    (setq-default indicate-buffer-boundaries 'left)
    (setq-default display-fill-column-indicator-character ?│)
    (add-hook 'prog-mode-hook 'display-fill-column-indicator-mode))

  (when (fboundp 'so-long-enable)
    (add-hook 'after-init-hook 'so-long-enable))

  (defun ffap-vlf ()
    "Find file at point with VLF."
    (interactive)
    (let ((file (ffap-file-at-point)))
      (unless (file-exists-p file)
        (error "File does not exist: %s" file))
      (vlf file)))

  ;; New location for backups.
  (setq backup-directory-alist
        `(("." . ,(expand-file-name "backups" user-emacs-directory))))

  ;; Silently delete execess backup versions
  (setq delete-old-versions t)

  ;; Only keep the last 3 backups of a file.
  (setq kept-old-versions 3)

  ;; Even version controlled files get to be backed up.
  (setq vc-make-backup-files t)

  ;; Use version numbers for backup files.
  (setq version-control t)

(add-hook 'before-save-hook 'whitespace-cleanup)

  (setq-default fill-column 79)

  (defun pc/screenshot-svg ()
    "Save a screenshot of the current frame as an SVG image.
  Saves to a temp file and puts the filename in the kill ring."
    (interactive)
    (let* ((filename (make-temp-file "Emacs" nil ".svg"))
           (data (x-export-frames nil 'svg)))
      (with-temp-file filename
        (insert data))
      (kill-new filename)
      (message filename)))

(with-eval-after-load 'python
  (set-eglot-client! '(python-mode python-ts-mode) '("ty" "server")))

  (use-package! magit
    :bind
    ("C-x g" . magit-status-here)
    ("C-c B" . magit-blame)
    :custom
    ;; Show word diffs for current hunk
    (magit-diff-refine-hunk t)
    (magit-repository-directories `((,pc/code-directory . 3)
                                    ("~" . 0)
                                    ("~/.life-in-plain-text/" . 0)))
    ;; Do not ask about this variable when cloning.
    (magit-clone-set-remote.pushDefault t))

  ;; Incremental blame?
  (use-package! git-blamed
    :defer t)

  ;; Major mode for editing git configuration files
  (use-package! git-modes
    :defer t)

  ;; Highlight diffs
  (use-package! diff-hl
    :defer
    :config
    (global-diff-hl-mode))

  (use-package! magit-todos
    :hook (magit-status-mode . magit-todos-mode)
    :config
    (setq magit-todos-exclude-globs '("*.css.map")))

(which-function-mode)

  (use-package! projectile
    :custom
    (projectile-project-search-path `((,pc/code-directory . 4)))
    (projectile-auto-discover nil)
    (projectile-indexing-method 'alien)
    (projectile-sort-order 'recently-active)
    :bind (:map projectile-mode-map
                ("C-c p" . projectile-command-map)))

  (use-package! ag
    :defer t)

  (setq js-indent-level 2)

  (defun pc/enable-minor-mode (my-pair)
    "Enable minor mode if filename match the regexp.  MY-PAIR is a cons cell (regexp . minor-mode)."
    (if (buffer-file-name)
        (if (string-match (car my-pair) buffer-file-name)
            (funcall (cdr my-pair)))))

  (defun pc/disable-whitespace-cleanup ()
    "Set whitespace-style to nil locally."
    (interactive)
    (setq-local whitespace-style nil))

  (use-package! prettier-js
    :defer t
    :config
    (add-hook 'js-mode-hook 'prettier-js-mode)
    (add-hook 'js-mode-hook #'pc/disable-whitespace-cleanup)
    (add-hook 'js-jsx-mode-hook 'prettier-js-mode)
    (add-hook 'js-jsx-mode-hook #'pc/disable-whitespace-cleanup)
    (add-hook 'js2-mode-hook 'prettier-js-mode)
    (add-hook 'js2-mode-hook #'pc/disable-whitespace-cleanup)
    (add-hook 'typescript-mode-hook 'prettier-js-mode)
    (add-hook 'typescript-mode-hook #'pc/disable-whitespace-cleanup)
    (add-hook 'web-mode-hook #'(lambda ()
                                 (pc/enable-minor-mode
                                  '("\\.jsx?\\'" . prettier-js-mode)))))

  (use-package! typescript-mode
    :defer t)

(use-package! ocaml-eglot
  :ensure t
  :after tuareg
  :hook
  (tuareg-mode . ocaml-eglot)
  (ocaml-eglot . eglot-ensure))

(use-package! reason-mode
  :hook (reason-mode . setup-reason-mode)

  :config
  (defun setup-reason-mode ()
    "Setup function for Reason mode."
    ;; Enable merlin-mode for OCaml/ReasonML integration
    (merlin-mode)
    ;; Ensure that refmt is run before saving Reason files
    (add-hook 'before-save-hook #'refmt-before-save nil 'local)))

(use-package! dune-format
  :hook (dune-mode . dune-format-on-save-mode))

(use-package! merlin
  :hook (tuareg-mode . merlin-mode))

;; accept completion from copilot and fallback to company
(use-package! copilot
  :hook (prog-mode . copilot-mode)
  :bind (:map copilot-completion-map
              ("<tab>" . 'copilot-accept-completion)
              ("TAB" . 'copilot-accept-completion)
              ("C-TAB" . 'copilot-accept-completion-by-word)
              ("C-<tab>" . 'copilot-accept-completion-by-word)))

(use-package! okra
  :defer t
  :custom
  (okra-tarides-admin-repo "~/code/segfault/admin")
  (okra-username "punchagan")
  (okra-team-members '("Alizter" "ElectreAAS" "art-w" "Leonidas-from-XIV" "punchagan" "shonfeder" "Sudha247")))

(use-package! org
  :bind (("C-c c" . org-capture)
         (:map org-mode-map
               ("C-c C-q" . counsel-org-tag))))

(setq org-directory "~/.life-in-plain-text/src/")
(setq org-return-follows-link t)
(setq org-insert-heading-respect-content nil)

;; Journal files stay chronological (new entries at the bottom, matching
;; the day's narrative order). Everything else gets new items at the
;; top -- easier to spot what just landed. First matching regexp wins.
(setq org-reverse-note-order
      '(("journal-.*\\.org\\'" . nil)
        (".*" . t)))

;; Deliberately minimal: each state earns its place by having an
;; actual use today. Add more (PROJ, STRT, HOLD, ...) only once
;; something concrete needs the distinction.
(after! org
  (setq org-todo-keywords
        '((sequence "DRAFT(f)" "IDEA(i)" "TODO(t)" "DOING(o)" "WAIT(w)" "|" "DONE(d)" "KILL(k)")))
  ;; Without this, completing a repeating task resets it to the first
  ;; keyword in the sequence above (DRAFT) instead of TODO.
  (setq org-todo-repeat-to-state "TODO"))

  (defun pc/html2org-clipboard ()
    "Convert clipboard contents from HTML to Org and then paste (yank)."
    (interactive)
    (kill-new (shell-command-to-string "xclip -o -t text/html | pandoc -f html -t org"))
    (yank))

  (setq org-complete-tags-always-offer-all-agenda-tags t)

  (setq org-agenda-files
        (expand-file-name "agenda-files.org" org-directory))

  ;; Enable a bunch of things, since we are going to use them, anyway..
  (require 'org-clock)
  (require 'org-agenda)
  (require 'org-capture)

  (setq org-enforce-todo-dependencies t)

  ;; Add a note whenever a task's deadline or scheduled date is changed.
  (setq org-log-redeadline 'time)
  (setq org-log-reschedule 'time)

  ;; How many days early a deadline item will begin showing up in your agenda list.
  (setq org-deadline-warning-days 7)

  ;; In the agenda view, days that have no associated tasks will still have a line showing the date.
  (setq org-agenda-show-all-dates t)

  ;; Scheduled items marked as complete will not show up in your agenda view.
  (setq org-agenda-skip-scheduled-if-done t)
  (setq org-agenda-skip-deadline-if-done t)

  ;; Trim padding/verbose block headers in multi-block agendas (like
  ;; the "a" Daily driver command) so more fits on screen at once.
  (setq org-agenda-compact-blocks t)

  ;; Doom defaults this to "-3d" (start the day-agenda 3 days in the
  ;; past). That's what made "g" seem stuck on a stale date -- it
  ;; wasn't broken, it was working as designed, just not the design we
  ;; want. Start on the actual current day instead.
  (setq org-agenda-start-day nil)

  ;; When an entry has both a SCHEDULED and a DEADLINE, org-agenda
  ;; shows it twice (once per date). Show only the deadline line --
  ;; it's the more binding of the two.
  (setq org-agenda-skip-scheduled-if-deadline-is-shown t)

  ;; Only useful for entries with a specific time of day, which we
  ;; don't really use yet -- mostly just empty vertical space otherwise.
  (setq org-agenda-use-time-grid nil)

(use-package! org-super-agenda
  :after org-agenda
  :config
  (org-super-agenda-mode 1))

  (setq org-agenda-custom-commands
        '(("a" "Daily driver"
           ((agenda ""
                    ((org-agenda-span 'day)
                     (org-super-agenda-groups
                      '((:name "Habits" :habit t)
                        (:name "Important" :priority "A")
                        ;; Dated DOING items get their own heading here
                        ;; instead of falling into "Tasks" -- same
                        ;; started-and-forgotten problem the undated
                        ;; "In progress" block below covers.
                        (:name "In progress" :todo "DOING")
                        ;; A missed deadline needs urgent action; a missed
                        ;; schedule just needs a new date -- kept separate.
                        (:name "Overdue" :deadline past)
                        (:name "Reschedule" :scheduled past)
                        (:name "Upcoming" :deadline future :scheduled future)
                        ;; Catch-all so today's ordinary items get a real
                        ;; label instead of falling into the unnamed
                        ;; default bucket. Matches John's "Tasks" group.
                        (:name "Tasks" :not (:habit t))))))
            ;; Undated DRAFT/TODO/DOING entries -- DRAFT unconditionally,
            ;; TODO/DOING only when neither SCHEDULED nor DEADLINE is
            ;; set. Split back into "In progress" (further along --
            ;; already started) above "Needs review" via super-agenda
            ;; groups.
            (org-ql-block '(or (todo "DRAFT")
                                (and (todo "TODO" "DOING")
                                     (not (or (scheduled) (deadline)))))
                          ((org-ql-block-header "")
                           (org-super-agenda-groups
                            '((:name "In progress" :todo "DOING")
                              (:name "Needs review" :todo ("DRAFT" "TODO"))))))))))

  (defface pc/agenda-draft-face
    '((t :background "#d33682" :foreground "white" :extend t))
    "Loud face for DRAFT entries in the agenda.")

  (defun pc/agenda-highlight-drafts ()
    "Paint a loud background across any DRAFT entry line in the agenda.

Uses `add-face-text-property' rather than `put-text-property' so this
background layers on top of whatever's already there (e.g. the boxed
todo-keyword face) instead of replacing it outright -- otherwise the
DRAFT keyword loses its box and looks like plain text."
    (save-excursion
      (goto-char (point-min))
      (while (not (eobp))
        (let* ((line-end (line-end-position))
               (line-text (buffer-substring (point) line-end)))
          (when (equal (org-find-text-property-in-string 'todo-state line-text) "DRAFT")
            (add-face-text-property (line-beginning-position) (1+ line-end)
                                     'pc/agenda-draft-face)))
        (forward-line 1))))

  (add-hook 'org-agenda-finalize-hook #'pc/agenda-highlight-drafts)

  (add-to-list 'org-capture-templates
               '("j"
                 "Journal"
                 entry
                 (file+olp+datetree pc/current-journal-file)
                 "* %?\n:PROPERTIES:\n:CREATED: %U\n:END:\n%a\n"))

  (add-to-list 'org-capture-templates
               '("t"
                 "Task"
                 entry
                 (file "tasks.org")
                 "* TODO %?\n:PROPERTIES:\n:CREATED: %U\n:END:\n%a\n"
                 :prepend t))

  (add-to-list 'org-capture-templates
               '("d"
                 "Draft"
                 entry
                 (file "Inbox.org")
                 "* DRAFT %U\n:PROPERTIES:\n:CREATED: %U\n:END:\n%?\n%a\n"
                 :prepend t))

  (defun pc/org-copy-entry (backend &optional clean)
    "Copy the current entry to the kill ring, as BACKEND.
`org' (the default) copies the raw subtree with its property drawer
stripped. Any other backend (gfm, md) exports that same text --
the whole subtree, folded or not -- body-only and without a table
of contents. Unlike Doom's `+org/export-to-clipboard', which exports
the visible part of the whole buffer (or the region).

With CLEAN (prefix arg, or `pc/org-copy-entry-clean'), drop TODO
keywords and tags too -- for org, by running it through the org
exporter instead of copying it raw."
    (interactive
     (list (intern (completing-read "Copy as: " '("org" "gfm" "md")
                                    nil t nil nil "org"))
           current-prefix-arg))
    (let* ((raw (pc/strip-property-drawer
                 (buffer-substring-no-properties
                  (save-excursion (org-back-to-heading t) (point))
                  (save-excursion (org-end-of-subtree t t) (point)))))
           ;; Export the raw text rather than `org-export-as' with
           ;; SUBTREEP: that turns the heading into the document title,
           ;; which body-only output then drops.
           (text (if (and (eq backend 'org) (not clean))
                     raw
                   (require (intern (format "ox-%s" backend)))
                   (org-export-string-as
                    raw backend t
                    `(:with-toc nil
                      ,@(when clean '(:with-todo-keywords nil :with-tags nil)))))))
      (kill-new text)
      (message "Copied entry as %s%s" backend (if clean " (clean)" ""))))

  (defun pc/org-copy-entry-clean (backend)
    "`pc/org-copy-entry', without TODO keywords and tags."
    (interactive
     (list (intern (completing-read "Copy (clean) as: " '("org" "gfm" "md")
                                    nil t nil nil "gfm"))))
    (pc/org-copy-entry backend t))

  (defun pc/org-refile-subtree-to-tasks ()
    "Refile the current subtree to the top of tasks.org -- a flat
file, no heading structure (see the \"t\" capture template), so this
just pastes it in at level 1."
    (interactive)
    (let ((tasks-buf (find-file-noselect (expand-file-name "tasks.org" org-directory))))
      (org-cut-subtree)
      ;; Set the continuation position when this function is called from org-map-entries
      (setq org-map-continue-from (point))
      (save-mark-and-excursion
        (set-buffer tasks-buf)
        (goto-char (point-min))
        (org-paste-subtree 1)
        (save-buffer))))

  (defun pc/heading-is-bare-timestamp-p ()
    "Return non-nil if the heading at point is just a capture
timestamp (see the \"d\" capture template) -- i.e. a placeholder
that's safe to overwrite via
`pc/promote-first-body-line-to-heading', not a real, deliberately
typed or auto-filled title (journal/task capture titles, protocol
capture link descriptions, ...)."
    (string-match-p "\\`\\[[0-9]\\{4\\}-[0-9]\\{2\\}-[0-9]\\{2\\}"
                     (org-get-heading t t t t)))

  (defun pc/promote-first-body-line-to-heading ()
    "If the heading at point is just a bare capture timestamp, move
the first line of the body into the heading and delete that line
from the body -- mirroring org-drafts'
`org-drafts-default-body-function' (move first line of body to the
title on state change). A no-op otherwise, so this is safe to call
unconditionally before dispatching any entry, not just ones from the
\"d\" capture template."
    (when (pc/heading-is-bare-timestamp-p)
      (save-excursion
        (org-back-to-heading t)
        (org-end-of-meta-data t)
        (let* ((body-start (point))
               (line-end (line-end-position))
               (first-line (string-trim (buffer-substring-no-properties body-start line-end))))
          (when (org-string-nw-p first-line)
            (delete-region body-start (min (1+ line-end) (point-max)))
            (org-edit-headline first-line))))))

  (defun pc/promote-captured-draft ()
    "After any capture finalizes, run `pc/promote-first-body-line-to-heading'
on the just-captured entry -- a no-op unless it's still a bare
capture timestamp."
    (when org-capture-last-stored-marker
      (org-with-point-at org-capture-last-stored-marker
        (pc/promote-first-body-line-to-heading)
        (save-buffer))))

  (add-hook 'org-capture-after-finalize-hook #'pc/promote-captured-draft)

  (defun pc/dispatch-todo ()
    "Mark the entry TODO and refile it to tasks.org."
    (interactive)
    (org-todo "TODO")
    (pc/org-refile-subtree-to-tasks))

  (defun pc/dispatch-kill ()
    "Mark the entry KILL and refile it to tasks.org."
    (interactive)
    (org-todo "KILL")
    (pc/org-refile-subtree-to-tasks))

  (defun pc/dispatch-zulip ()
    "Post the entry to Zulip, or update the message if it was posted.
Without a destination yet, ask for one instead; post with this again."
    (interactive)
    (if (and (org-entry-get nil "ZULIP_REALM")
             (or (org-entry-get nil "ZULIP_SEND_TO")
                 (and (org-entry-get nil "ZULIP_STREAM")
                      (org-entry-get nil "ZULIP_TOPIC"))))
        (zulip-org-dwim-subtree)
      (zulip-org-set-destination-subtree)))

  ;; transient used to load incidentally via magit-todos' old eager
;; startup load; now that magit-todos is properly deferred, this needs
;; to be explicit. transient itself is small/built into Emacs 28+, so
;; this is cheap.
(require 'transient)

(transient-define-prefix pc/dispatch-entry ()
    "Dispatch the current entry to its next state."
    ["Dispatch entry"
     ("t" "TODO" pc/dispatch-todo)
     ("j" "Journal (nothing to do)" pc/org-refile-subtree-to-journal)
     ("k" "KILL" pc/dispatch-kill)
     ("w" "Refile" org-refile)
     ("c" "Copy to clipboard (org/gfm/md)" pc/org-copy-entry)
     ("C" "Copy, without TODO/tags" pc/org-copy-entry-clean)
     ("h" "Howdy share with…" howdy-share-to)
     ("z" "Post to Zulip" pc/dispatch-zulip)])

  (map! :map org-mode-map "C-c d" #'pc/dispatch-entry)

(defun pc/show-agenda ()
  "Raise the journal frame and show today's agenda."
  (interactive)
  (pc/select-window-by-name "What are you doing?")
  (delete-other-windows)
  (let ((org-agenda-span 'day))
    (org-agenda nil "a")
    (org-agenda-goto-today)))

(defun pc/capture-draft ()
  "Raise the journal frame and capture a quick, zero-decision draft.
Categorize it later via the \"Needs review\" agenda group or
`pc/dispatch-entry' (C-c d)."
  (interactive)
  (pc/select-window-by-name "What are you doing?")
  (delete-other-windows)
  (org-capture nil "d"))

(defun pc/goto-clock ()
  "Raise the journal frame and jump to the current clocked entry.
Prompts for one from the last few if nothing is currently clocked."
  (interactive)
  (pc/select-window-by-name "What are you doing?")
  (delete-other-windows)
  (org-clock-goto (not (org-clocking-p)))
  (org-narrow-to-subtree)
  (outline-show-subtree)
  (goto-char (buffer-end 1)))

(defun pc/goto-today-journal ()
  "Raise the journal frame and narrow to today's journal entry.
Internal helper, used by `pc/work-today' -- not one of the three
global-shortcut commands above."
  (pc/select-window-by-name "What are you doing?")
  (delete-other-windows)
  (org-capture-goto-target "j")
  (org-narrow-to-subtree))

(defun pc/get-frame-by-name (title)
  "Return frame with the given TITLE.
  If no such frame exists, creates a new frame."
  (or
   (car (filtered-frame-list
         (lambda (f)
           (string= title (cdr (assq 'title (frame-parameters f)))))))
   (make-frame
    `((title . ,title)
      (fullscreen . maximized)))))

(defun pc/select-window-by-name (title)
  "Raise the window with the specified TITLE."
  (let ((frame (pc/get-frame-by-name title)))
    (select-frame frame)
    (select-frame-set-input-focus (selected-frame))))

  (defun pc/work-today ()
    "Create a journal entry with today's work tasks"
    (interactive)
    (let* ((date (format-time-string "%Y-%m-%d"))
           (title "Notes for Today")
           (org-last-tags-completion-table
            (org-global-tags-completion-table
             (org-agenda-files)))
           (tags
            (org-completing-read "Tags:" #'org-tags-completion-function))
           (headlines (org-ql-query
                        :select '(org-get-heading t t t t)
                        :from (org-agenda-files)
                        :where `(and (clocked :on ,date) (tags tags)))))

      ;; Exit early if no matching headlines
      (when (not headlines)
        (user-error "No matching headlines"))

      (when (org-clocking-p)
        (org-clock-out))
      (pc/goto-today-journal)
      (end-of-buffer)
      (org-insert-heading-after-current)
      (insert title)
      (org-set-tags tags)
      (end-of-buffer)
      (mapc (lambda (item) (insert (format "- %s\n" (org-no-properties item)))) headlines)))

  (defun pc/entries-created-today-count ()
    "Return the number of entries across `org-agenda-files' with a
:CREATED: property dated today."
    (let ((today (format-time-string "%Y-%m-%d"))
          (count 0))
      (org-map-entries
       (lambda ()
         (let ((created (org-entry-get nil "CREATED")))
           (when (and created (string-match-p (regexp-quote today) created))
             (setq count (1+ count)))))
       nil 'agenda)
      count))

  (use-package! org-ql
    :defer t
    :config
    (org-ql-defpred created-today ()
      "Return non-nil if entry's :CREATED: property is dated today.
Unlike the built-in `ts-inactive' predicate, this only looks at
:CREATED:, so it won't also match entries with some other inactive
timestamp today (e.g. a habit's completion logged in :LOGBOOK:)."
      :body
      (let ((created (org-entry-get (point) "CREATED")))
        (and created (string-match-p (regexp-quote (format-time-string "%Y-%m-%d")) created)))))

  (defun pc/agenda-created-today ()
    "Show entries across `org-agenda-files' with a :CREATED: property
dated today -- the same entries counted by
`pc/entries-created-today-count'."
    (interactive)
    (org-ql-search (org-agenda-files)
      '(created-today)
      :title "Created today"))

  (defun pc/current-task-to-status ()
    (interactive)
    (if (fboundp 'org-clocking-p)
        (if (org-clocking-p)
            (call-process "dconf" nil nil nil "write"
                          "/org/gnome/shell/extensions/simple-message/message"
                          (concat "'" (org-clock-get-clock-string) "'"))
          (let ((count (pc/entries-created-today-count)))
            (call-process "dconf" nil nil nil "write"
                          "/org/gnome/shell/extensions/simple-message/message"
                          (format "'%d %s created today'"
                                  count (if (= count 1) "entry" "entries")))))))
  (run-with-timer 30 60 #'pc/current-task-to-status)
  (add-hook 'org-clock-in-hook #'pc/current-task-to-status)
  (add-hook 'org-clock-out-hook #'pc/current-task-to-status)
  (add-hook 'org-clock-cancel-hook #'pc/current-task-to-status)
  (add-hook 'org-clock-goto-hook #'pc/current-task-to-status)

(use-package! zulip-helpers
  :defer t)

  (defun pc/zulip-to-org (begin end)
    (interactive "r")
    (when (use-region-p)
      (shell-command-on-region begin end "pandoc -r markdown -w org" t t)))

  (require 'org-protocol)

  (add-to-list
     'org-capture-templates
     '("p"
       "Protocol"
       entry
       (file "Inbox.org")
       "* DRAFT %:description\n:PROPERTIES:\n:CREATED: %U\n:END:\n\n%:link\n\n#+begin_quote\n%i\n#+end_quote\n"
       :prepend t))

  (require 'org-tempo)

  (defun pc/voice-note-created-timestamp (recording-name)
    "Return an inactive Org timestamp string for RECORDING-NAME's
embedded capture time (e.g. \"20261123_093855\", the voice-recorder
app's filename), or the current time if it doesn't match that
pattern."
    (if (string-match "\\([0-9]\\{8\\}\\)_\\([0-9]\\{6\\}\\)" recording-name)
        (let* ((d (match-string 1 recording-name))
               (tm (match-string 2 recording-name))
               (time (encode-time
                      (string-to-number (substring tm 4 6))
                      (string-to-number (substring tm 2 4))
                      (string-to-number (substring tm 0 2))
                      (string-to-number (substring d 6 8))
                      (string-to-number (substring d 4 6))
                      (string-to-number (substring d 0 4)))))
          (format-time-string (org-time-stamp-format :long :inactive) time))
      (format-time-string (org-time-stamp-format :long :inactive))))

  (defun pc/file-voice-transcript-as-draft (txt-file created &optional audio-file)
    "Insert TXT-FILE's contents as a new level-1 DRAFT entry at the top
of Inbox.org -- same shape as the \"d\" capture template. The
transcript's first line becomes the heading and the rest becomes the
body, mirroring org-drafts' `org-drafts-default-body-function' (move
first line of body to the title) -- Whisper's .txt output already
has one line per segment/sentence, so this lines up naturally. CREATED
is an inactive Org timestamp string for the entry's :CREATED:
property. If AUDIO-FILE is given, a link to it goes on the first line
of the body, so the recording can be replayed when the transcript
isn't clear."
    (let* ((text (string-trim (with-temp-buffer
                                 (insert-file-contents txt-file)
                                 (buffer-string))))
           (nl (string-match "\n" text))
           (title (string-trim (if nl (substring text 0 nl) text)))
           (body (if nl (string-trim (substring text (1+ nl))) ""))
           (audio (if audio-file
                      (format "Audio: [[file:%s][%s]]\n"
                              (abbreviate-file-name audio-file)
                              (file-name-nondirectory audio-file))
                    ""))
           (entry (format "* DRAFT %s\n:PROPERTIES:\n:CREATED: %s\n:END:\n%s%s\n"
                           title created audio body)))
      (with-current-buffer (find-file-noselect (expand-file-name "Inbox.org" org-directory))
        (goto-char (point-min))
        (org-paste-subtree 1 entry)
        (save-buffer))))

  (defun pc/capture-voice-note (txt-file recording-name &optional audio-file)
    "Entry point for process-voice-notes.sh (via emacsclient): file
TXT-FILE's transcript into Inbox.org as a DRAFT, dated from
RECORDING-NAME's embedded timestamp and linking to AUDIO-FILE (the
path the recording will have once processed) when given."
    (pc/file-voice-transcript-as-draft
     txt-file (pc/voice-note-created-timestamp recording-name) audio-file))

  (setq org-babel-load-languages '((emacs-lisp . t)
                                   (python . t)
                                   (sh . t)))

  (require 'ob-emacs-lisp)
  (require 'ob-python)

;; ox-reveal registers itself as an export backend when loaded, which
;; is what makes "R" (Reveal.js) show up in the C-c C-e dispatcher --
;; a bare :defer t would mean that never happens, since nothing else
;; triggers the load. `ox' (the export machinery org-export-dispatch
;; itself lives in) stays unloaded until an export is actually
;; attempted -- unlike `org', which loads early regardless -- so
;; deferring to it keeps ox-reveal out of startup while still getting
;; a populated dispatcher menu the first time it's needed.
(use-package! ox-reveal
  :defer t)
(after! ox
  (require 'ox-reveal))

;; Same reasoning as ox-reveal: registers an export backend on load,
;; so needs an explicit trigger to appear in the C-c C-e dispatcher
;; rather than staying fully dormant.
(use-package! ox-gist
  :defer t)
(after! ox
  (require 'ox-gist))

  (use-package! markdown-mode :defer t)

(use-package! ox-gfm
  :defer t)
(after! ox
  (add-to-list 'org-export-backends 'gfm)
  (require 'ox-gfm))

  (use-package! markdown-toc :defer t)

;; Same reasoning as ox-reveal: registers an export backend on load,
;; so needs an explicit trigger to appear in the C-c C-e dispatcher
;; rather than staying fully dormant.
(use-package! ox-hugo
  :defer t)
(after! ox
  (require 'ox-hugo))

(defun org-hugo-new-subtree-post-capture-template ()
  "Returns `org-capture' template string for new Hugo post."
  (let* ((date (format-time-string (org-time-stamp-format :long :inactive) (org-current-time)))
         (title (read-from-minibuffer "Post Title: ")) ;Prompt to enter the post title
         (fname (org-hugo-slug title)))
    (mapconcat #'identity
               `(
                 ,(concat "* DRAFT " title " :noexport:")
                 ":PROPERTIES:"
                 ,(concat ":EXPORT_FILE_NAME: " fname)
                 ,(concat ":EXPORT_DATE: " date) ;Enter current date and time
                 ,(concat ":CREATED: " date)
                 ":EXPORT_DESCRIPTION:"
                 ":EXPORT_HUGO_CUSTOM_FRONT_MATTER:"
                 ":END:"
                 "- [ ] Add an image; for og:image, set :EXPORT_HUGO_CUSTOM_FRONT_MATTER: :images '(\"ox-hugo/photo.jpg\")"
                 "%?\n")          ;Place the cursor here finally
               "\n")))

(add-to-list 'org-capture-templates
             '("b"
               "Blog post for punchagan.muse-amuse.in"
               entry
               (file "draft-blog-posts.org")
               (function org-hugo-new-subtree-post-capture-template)
               :prepend t))

(defun pc/set-export-file-name-from-heading ()
  "Set EXPORT_FILE_NAME to org-hugo-slug of the current heading title."
  (interactive)
  (let ((heading (org-get-heading t t t t))) ; Get the heading title with `TODO`, priority, and tags stripped
    (if heading
        (let ((slug (org-hugo-slug heading)))
          (org-set-property "EXPORT_FILE_NAME" slug)
          (message "EXPORT_FILE_NAME set to '%s'" slug))
      (message "No heading found at point."))))

(org-link-set-parameters "hugo" :export #'pc/org-hugo-link-export-to-md)

(defvar pc/ignore-hugo-links-in-export nil
  "When non-nil, `pc/org-hugo-link-export-to-md' leaves hugo: links
as-is on a non-Hugo backend instead of erroring. Let-bound by
`pc/export-blog-posts', so other exports still catch broken
hugo: links as errors.")

(defun pc/org-hugo-link-export-to-md (path desc backend &optional info)
  "Export a link to a Hugo blog link in markdown format."
  (cond
   ((eq backend 'md)
    (if (equal org-export-current-backend 'hugo)
        (format "[%s]({{< relref \"%s\" >}})" desc path)
      (error "Cannot export Hugo link to non-Hugo backend")))
   (pc/ignore-hugo-links-in-export
    (format "[[hugo:%s][%s]]" path desc))
   (t (error "Cannot export Hugo link to non-Hugo backend"))))

(defun pc/get-blog-headline-links (filename)
  "Return a list of cons cells of headline text and EXPORT_FILE_NAME links in FILENAME."
  (with-temp-buffer
    (insert-file-contents filename)
    (save-restriction
      (widen)
      (seq-filter
       #'identity
       (org-element-map (org-element-parse-buffer 'headline) 'headline
         (lambda (hl)
           (let ((export-file-name (org-element-property :EXPORT_FILE_NAME hl))
                 (headline-text (org-element-property :raw-value hl)))
             (when export-file-name
               (cons (format "%s (%s)" headline-text export-file-name)
                     (concat "hugo:" export-file-name))))))))))

(defun pc/insert-hugo-cross-link ()
  "Insert a link with the 'hugo:' protocol.

The link completion will include all headlines with an
EXPORT_FILE_NAME tag. If a region is selected, replace it with the link."
  (interactive)
  (let* ((blog-files
          (mapcar
           (lambda (x) (expand-file-name x org-directory))
           '("draft-blog-posts.org" "blog-posts.org")))
         (headline-links
          (apply 'append (mapcar 'pc/get-blog-headline-links blog-files)))
         ;; Prompt the user to select a link
         (selected-link (completing-read "Select link: " (mapcar 'car headline-links))))
    (when selected-link
      (let ((link (cdr (assoc selected-link headline-links)))
            (description (if (use-region-p)
                             (buffer-substring-no-properties (region-beginning) (region-end))
                           (read-string "Description: "))))
        (if (use-region-p)
            (delete-region (region-beginning) (region-end)))
        (insert (format "[[%s][%s]]" link description))))))

(defvar pc/people-files '("contacts.org" "people.org")
  "Files, relative to `org-directory', with the targets of person: links.")

(org-link-set-parameters "person"
                         :follow #'pc/person-link-follow
                         :export #'pc/person-link-export)

(defun pc/person-find (key)
  "Return a marker at the heading whose PERSON property is KEY, or nil."
  (cl-loop for file in pc/people-files
           for path = (expand-file-name file org-directory)
           thereis (and (file-exists-p path)
                        (with-current-buffer (find-file-noselect path)
                          (org-with-wide-buffer
                           (goto-char (point-min))
                           (when (re-search-forward
                                  (format "^[ \t]*:PERSON:[ \t]+%s[ \t]*$"
                                          (regexp-quote key))
                                          nil t)
                             (org-back-to-heading t)
                             (point-marker)))))))

(defun pc/person-link-follow (key _)
  "Go to the heading of the person with KEY."
  (let ((marker (or (pc/person-find key)
                    (user-error "No one has PERSON %s" key))))
    (pop-to-buffer-same-window (marker-buffer marker))
    (widen)
    (goto-char marker)
    (org-fold-show-context)))

(defun pc/person-link-export (key desc backend info)
  "Export a person: link as a link to their PUBLIC URL, or as plain text.
Only the first link to a person in an export becomes a link; later ones
are plain text.  An unknown KEY is an error, so that a typo doesn't
quietly drop a link."
  (let* ((marker (or (pc/person-find key)
                     (error "person: link to unknown PERSON %s" key)))
         (linked (or (plist-get info :pc-linked-people)
                     (let ((table (make-hash-table :test #'equal)))
                       (plist-put info :pc-linked-people table)
                       table)))
         (url (and (not (gethash key linked))
                   (org-entry-get marker "PUBLIC")))
         (desc (or desc (org-with-point-at marker (org-get-heading t t t t)))))
    (when url
      (puthash key t linked))
    (cond
     ((not url) desc)
     ((org-export-derived-backend-p backend 'md) (format "[%s](%s)" desc url))
     ((org-export-derived-backend-p backend 'html)
      (format "<a href=\"%s\">%s</a>" url desc))
     ((org-export-derived-backend-p backend 'org) (format "[[%s][%s]]" url desc))
     (t (format "%s (%s)" desc url)))))

(defun pc/person-candidates ()
  "Return an alist of (NAME . MARKER) for the headings in `pc/people-files'.
Names that repeat get a number, so that each candidate is distinct."
  (let ((seen (make-hash-table :test #'equal))
        candidates)
    (dolist (file pc/people-files)
      (let ((path (expand-file-name file org-directory)))
        (when (file-exists-p path)
          (with-current-buffer (find-file-noselect path)
            (org-with-wide-buffer
             (org-map-entries
              (lambda ()
                (let* ((name (org-get-heading t t t t))
                       (n (cl-incf (gethash name seen 0))))
                  (push (cons (if (> n 1) (format "%s <%d>" name n) name)
                              (point-marker))
                        candidates)))))))))
    (nreverse candidates)))

(defun pc/person-slug (name)
  "Make a PERSON key from NAME, like jane-doe."
  (let ((slug (string-trim (replace-regexp-in-string
                            "[^a-z0-9]+" "-" (downcase name))
                           "-+" "-+")))
    (if (string-empty-p slug) "person" slug)))

(defun pc/person-key (marker)
  "Return the PERSON key of the heading at MARKER, giving it one if needed."
  (or (org-entry-get marker "PERSON")
      (let* ((base (pc/person-slug
                    (org-with-point-at marker (org-get-heading t t t t))))
             (key base)
             (n 1))
        (while (pc/person-find key)
          (setq key (format "%s-%d" base (cl-incf n))))
        (org-entry-put marker "PERSON" key)
        (with-current-buffer (marker-buffer marker) (save-buffer))
        key)))

(defun pc/person-new (name)
  "Add NAME to people.org, and return a marker at the new heading."
  (with-current-buffer (find-file-noselect
                        (expand-file-name "people.org" org-directory))
    (org-with-wide-buffer
     (goto-char (point-max))
     (unless (bolp) (insert "\n"))
     (insert "* " name "\n")
     (forward-line -1)
     (point-marker))))

(defun pc/insert-person ()
  "Insert a person: link to someone in `pc/people-files'.
The link's text is the active region, which it replaces, or asked for."
  (interactive)
  (let* ((candidates (pc/person-candidates))
         (choice (completing-read "Person: " candidates))
         (marker (or (cdr (assoc choice candidates))
                     (and (y-or-n-p (format "Add %s to people.org? " choice))
                          (pc/person-new choice))
                     (user-error "No one picked")))
         (key (pc/person-key marker))
         (desc (if (use-region-p)
                   (prog1 (buffer-substring-no-properties
                           (region-beginning) (region-end))
                     (delete-region (region-beginning) (region-end)))
                 (read-string "Text: " (car (split-string choice))))))
    (insert (format "[[person:%s][%s]]" key desc))))

(defun pc/person-at-point ()
  "Return the PERSON key at point: of a person: link, or of the heading."
  (let ((context (org-element-context)))
    (if (and (eq (org-element-type context) 'link)
             (equal (org-element-property :type context) "person"))
        (org-element-property :path context)
      (org-entry-get nil "PERSON"))))

(defun pc/person-backlinks (key)
  "Show the entries in `org-directory' that link to the person with KEY."
  (interactive
   (list (or (and (derived-mode-p 'org-mode) (pc/person-at-point))
             (let* ((candidates
                     (cl-loop for (name . marker) in (pc/person-candidates)
                              for key = (org-entry-get marker "PERSON")
                              when key collect (cons name key)))
                    (choice (completing-read "Person: " candidates nil t)))
               (cdr (assoc choice candidates))))))
  (let* ((link (format "[[person:%s]" key))
         (files (process-lines-ignore-status
                 "rg" "--files-with-matches" "--fixed-strings" "--glob" "*.org"
                 link (expand-file-name org-directory))))
    (if (not files)
        (message "No links to %s" key)
      (org-ql-search files `(regexp ,(regexp-quote link))
        :title (format "Links to %s" key)))))

(defun pc/person-names (marker)
  "Return the names the person at MARKER goes by: name, first name, aliases."
  (let ((name (org-with-point-at marker (org-get-heading t t t t))))
    (delete-dups
     (seq-remove #'string-empty-p
                 (append (list name (car (split-string name)))
                         (mapcar #'string-trim
                                 (split-string
                                  (or (org-entry-get marker "ALIASES") "")
                                  ",")))))))

(defun pc/person-link-mentions (marker files)
  "Ask to turn each mention of the person at MARKER in FILES into a link."
  (interactive
   (list (let ((key (and (derived-mode-p 'org-mode) (pc/person-at-point))))
           (or (and key (pc/person-find key))
               (let ((candidates (pc/person-candidates)))
                 (cdr (assoc (completing-read "Person: " candidates nil t)
                             candidates)))))
         (if current-prefix-arg
             (completing-read-multiple
              "Files: " (directory-files org-directory nil "\\.org\\'"))
           '("blog-posts.org" "draft-blog-posts.org"))))
  (let* ((key (pc/person-key marker))
         (regexp (concat "\\b" (regexp-opt (pc/person-names marker)) "\\b"))
         (case-fold-search t)
         (linked 0))
    (catch 'quit
      (dolist (file files)
        (with-current-buffer (find-file-noselect
                              (expand-file-name file org-directory))
          (save-excursion
            (goto-char (point-min))
            (while (re-search-forward regexp nil t)
              (let ((start (match-beginning 0))
                    (end (match-end 0)))
                (unless (save-excursion
                          (goto-char start)
                          (eq (org-element-type (org-element-context)) 'link))
                  (let ((overlay (make-overlay start end)))
                    (overlay-put overlay 'face 'query-replace)
                    (pop-to-buffer-same-window (current-buffer))
                    (org-fold-show-context)
                    (recenter)
                    (pcase (unwind-protect
                               (read-char-choice
                                (format "Link to %s? (y, n, q) " key) '(?y ?n ?q))
                             (delete-overlay overlay))
                      (?y (let ((text (buffer-substring-no-properties start end)))
                            (delete-region start end)
                            (goto-char start)
                            (insert (format "[[person:%s][%s]]" key text)))
                          (cl-incf linked))
                      (?q (throw 'quit nil)))))))))))
    (message "Linked %d mentions of %s; save the buffers to keep them"
             linked key)))

(defun pc/remove-howdy-properties (_backend)
  "Remove howdy's properties, like who an entry was shared with, from
the buffer being exported.  For `org-export-before-parsing-functions'."
  (goto-char (point-min))
  (let ((case-fold-search t))
    (while (re-search-forward "^[ \t]*:HOWDY_[A-Z_]*:.*\n?" nil t)
      (replace-match ""))))

(defun pc/export-blog-posts ()
  "Org-export blog-posts.org into the blog repo's content-org/all-posts.org.
The blog repo's location is read from blog-posts.org's own
HUGO_BASE_DIR keyword."
  (interactive)
  (require 'ox-org)
  (with-current-buffer (find-file-noselect (expand-file-name "blog-posts.org" org-directory))
    (let* ((base-dir (cadr (assoc "HUGO_BASE_DIR" (org-collect-keywords '("HUGO_BASE_DIR")))))
           (outfile (expand-file-name "content-org/all-posts.org" base-dir))
           (org-export-use-babel nil)
           (org-export-before-parsing-functions
            (cons #'pc/remove-howdy-properties org-export-before-parsing-functions))
           (pc/ignore-hugo-links-in-export t))
      (org-export-to-file 'org outfile
        nil nil nil nil
        '(:with-title nil :with-author nil :with-email nil
          :with-date nil :with-creator nil :time-stamp-file nil
          :with-tags t :with-properties t)))))

(defun pc/entry-date-at-point ()
  "Return the day number (see `time-to-days') for the entry at point,
from its :CREATED: property. All capture templates are expected to
set it -- see doom.org for which ones do."
  (let ((created (org-entry-get nil "CREATED" t)))
    (and created (time-to-days (org-time-string-to-time created)))))

(defun pc/strip-property-drawer (entry)
  "Return ENTRY (a subtree's text) with its own property drawer, if
any, removed entirely."
  (with-temp-buffer
    (org-mode)
    (insert entry)
    (goto-char (point-min))
    (forward-line 1)
    (when (looking-at org-property-drawer-re)
      (delete-region (point) (min (point-max) (1+ (match-end 0)))))
    (buffer-string)))

(defun pc/collect-tagged-subtrees (tag start-day end-day)
  "Return the full text of every entry tagged TAG across
`org-agenda-files' whose date (`pc/entry-date-at-point') falls
between START-DAY and END-DAY, inclusive, ordered chronologically by
that date. Entries are left in place; this only reads and copies.
Each entry's own property drawer is stripped from the copy.

Once an entry is copied, its descendants are skipped: they're already
in the copy, and they'd otherwise match again on their own, since
they inherit TAG and (without a :CREATED: of their own) the date.

Skips blog-posts.org and draft-blog-posts.org -- these hold the
weekly posts themselves (and drafts thereof), so scanning them here
would fold earlier weekly posts, or the in-progress one, back into
themselves."
  (let ((blog-files (mapcar (lambda (f) (expand-file-name f org-directory))
                             '("blog-posts.org" "draft-blog-posts.org")))
        entries)
    (org-map-entries
     (lambda ()
       (let ((date (pc/entry-date-at-point)))
         (when (and date (<= start-day date end-day))
           (let ((end (save-excursion (org-end-of-subtree t t) (point))))
             (push (cons date
                         (pc/strip-property-drawer
                          (buffer-substring-no-properties (point) end)))
                   entries)
             (setq org-map-continue-from end)))))
     tag
     (seq-remove (lambda (f) (member f blog-files)) (org-agenda-files)))
    (mapcar #'cdr (sort entries (lambda (a b) (< (car a) (car b)))))))

(defun pc/habit-weekly-counts (start-day end-day)
  "Return an alist of (HEADING . COUNT) for every entry across
`org-agenda-files' with a non-nil :SHOW_IN_WEEKLY: property, COUNT
being how many times it was marked DONE between START-DAY and
END-DAY (inclusive).

Counts are read off the habit's own state-change log lines (e.g. -
State \"DONE\"       from \"\"           [2026-07-25 Sat 23:24] --
see recurring.org), not a :LOGBOOK: drawer -- these habits log
completions directly under the heading.

Only scans agenda files that actually contain a :SHOW_IN_WEEKLY:
property (a cheap raw-text pre-filter) rather than scope `'agenda',
which would force `org-map-entries' to build/walk the org-element
cache for every agenda file just to check one property on each of
their headings -- painfully slow once those files add up to tens of
thousands of lines."
  (let* ((habit-files
          (seq-filter
           (lambda (f)
             (with-temp-buffer
               (insert-file-contents f)
               (goto-char (point-min))
               (search-forward ":SHOW_IN_WEEKLY:" nil t)))
           (org-agenda-files)))
         counts)
    (org-map-entries
     (lambda ()
       (when (org-entry-get nil "SHOW_IN_WEEKLY")
         (let ((heading (org-get-heading t t t t))
               (body (buffer-substring-no-properties
                      (point) (save-excursion (org-end-of-subtree t t) (point))))
               (count 0)
               (pos 0))
           (while (string-match
                   "- State \"DONE\"\\s-+from \"[^\"]*\"\\s-+\\[\\([^]]+\\)\\]"
                   body pos)
             ;; Grab match data before `org-time-string-to-time' runs its
             ;; own regexp matching -- match-data is global, so calling it
             ;; first would clobber `match-end' below and loop forever on
             ;; the same match.
             (let ((timestamp (match-string 1 body))
                   (next-pos (match-end 0)))
               (when (<= start-day (time-to-days (org-time-string-to-time timestamp)) end-day)
                 (setq count (1+ count)))
               (setq pos next-pos)))
           (push (cons heading count) counts))))
     nil habit-files)
    (nreverse counts)))

(defun pc/habit-weekly-report (start-day end-day)
  "Return an Org subtree (as text, a level-1 heading followed by a
plain list) summarizing every :SHOW_IN_WEEKLY: habit's count between
START-DAY and END-DAY -- for `pc/create-weekly' to paste in
alongside the week's collected entries. nil when nothing's tagged
:SHOW_IN_WEEKLY: yet, so there's nothing to paste."
  (let ((counts (pc/habit-weekly-counts start-day end-day)))
    (when counts
      (concat "* Habits\n"
              (mapconcat
               (lambda (c) (format "- %s: %d time%s" (car c) (cdr c)
                                    (if (= (cdr c) 1) "" "s")))
               counts "\n")
              "\n"))))

(defun pc/iso-week-title (start-day end-day)
  "Return \"Weekly #N (YYYY)\" for the ISO week/year of the Thursday
falling within START-DAY and END-DAY (inclusive, `time-to-days'
values) -- ISO 8601 assigns a week's number/year by its Thursday.
Falls back to the midpoint of the range if it doesn't contain one."
  (require 'cal-iso)
  (let* ((thursday (or (cl-loop for d from start-day to end-day
                                 when (= (calendar-day-of-week
                                          (calendar-gregorian-from-absolute d))
                                         4)
                                 return d)
                        (/ (+ start-day end-day) 2)))
         (iso (calendar-iso-from-absolute thursday)))
    (format "Weekly #%d (%d)" (nth 0 iso) (nth 2 iso))))

(defun pc/create-weekly (tag title start end)
  "Collect every entry tagged TAG across `org-agenda-files' dated
between START and END (inclusive) and drop them, as level-2 child
subtrees, into a new draft Hugo post titled TITLE, created via the
\"b\" capture template. Sources are left untouched; entries are
copied, not refiled.

Also appends a \"Habits\" section (see `pc/habit-weekly-report')
tallying any :SHOW_IN_WEEKLY: habit's completions over the same
range -- easy, low-effort weekly filler (\"3 gym sessions this
week\") for whichever habits are worth surfacing that way. Skipped
entirely when nothing's tagged :SHOW_IN_WEEKLY: yet.

Interactively prompts for TAG, restricted to known tags across
`org-agenda-files' -- there's nothing to collect for a tag nobody's
used -- defaulting to \"weekly\"; the date range (defaulting to the
last 7 days); and TITLE, pre-filled with \"Weekly #N (YYYY)\" for
that range's ISO week (see `pc/iso-week-title'), editable before
confirming."
  (interactive
   (let* ((tag (let ((org-last-tags-completion-table
                      (org-global-tags-completion-table (org-agenda-files))))
                 (completing-read "Use entries tagged with: "
                                   org-last-tags-completion-table
                                   nil t nil nil "weekly")))
          (start (org-read-date nil t nil "Start date"
                                 (time-subtract (current-time) (days-to-time 7))))
          (end (org-read-date nil t nil "End date"))
          (title (read-string "Title: "
                               (pc/iso-week-title (time-to-days start) (time-to-days end)))))
     (list tag title start end)))
  (let* ((start-day (time-to-days start))
         (end-day (time-to-days end))
         (entries (pc/collect-tagged-subtrees tag start-day end-day)))
    (unless entries
      (user-error "No entries tagged :%s: between %s and %s" tag
                  (format-time-string "%Y-%m-%d" start)
                  (format-time-string "%Y-%m-%d" end)))
    ;; org-hugo-new-subtree-post-capture-template always prompts for its
    ;; own title via `read-from-minibuffer' with no way to pass one in --
    ;; feed it TITLE instead of prompting a second time.
    (cl-letf (((symbol-function 'read-from-minibuffer) (lambda (&rest _) title)))
      (org-capture nil "b"))
    ;; No H:0: sections export as real headings (styled light in the theme).
    (org-entry-put (point) "EXPORT_OPTIONS" "tags:nil")
    (dolist (entry entries)
      (org-paste-subtree 2 entry))
    (let ((habits (pc/habit-weekly-report start-day end-day)))
      (when habits
        (org-paste-subtree 2 habits)))
    ;; `org-hugo-auto-export-mode' only skips its after-save export
    ;; while `real-this-command' is `org-capture-finalize' -- true
    ;; when the user hits C-c C-c, but not for this plain Lisp call.
    ;; Fake it so `pc/promote-captured-draft''s `save-buffer' (and
    ;; capture's own save) doesn't trigger a premature Hugo export of
    ;; a draft subtree that's still mid-assembly.
    (let ((real-this-command 'org-capture-finalize))
      (org-capture-finalize))))

(defun pc/review-weekly-candidates (tag start end)
  "Show, in a normal Org tags-search agenda buffer, every entry
across `org-agenda-files' dated (`pc/entry-date-at-point') between
START and END that ISN'T tagged TAG -- a quick pre-`pc/create-weekly'
review of what might be worth tagging in before running it.
Interactively prompts for TAG (defaulting to \"weekly\", same as
`pc/create-weekly') and the date range (defaulting to the last 7
days).

Delegates the tag exclusion to `org-tags-view' itself (native, so it
gets the usual agenda tag-matching semantics for free) and layers the
date-range check on top via `org-agenda-skip-function' -- Org's own
match-string syntax can express property comparisons, but not
cleanly against a range computed from today's date, so this is done
in Lisp instead, reusing `pc/entry-date-at-point' the same way
`pc/collect-tagged-subtrees' and `pc/habit-weekly-counts' do.

The skip function only advances past the CURRENT heading (via
`outline-next-heading') when it doesn't qualify, not its whole
subtree (`org-end-of-subtree' would jump past all descendants too)
-- journal entries nest under dateless year/month/day container
headings with no :CREATED: of their own, so skipping a container's
whole subtree because IT has no date would silently skip every
dated entry underneath it as well.

`org-tags-view' also stamps a `org-redo-cmd' TEXT PROPERTY across the
whole buffer -- baked from its own hardcoded call back to itself and
the bare tag match string -- right before marking the buffer
read-only. That's what `g' (`org-agenda-redo') actually reads, not
the `org-agenda-redo-command' variable directly, and it's already
done by the time `org-tags-view' returns here, so merely re-`setq'ing
that variable afterward has no effect. Overwrite the same text
property directly instead, so `g' re-applies the same filtering."
  (interactive
   (let* ((tag (let ((org-last-tags-completion-table
                      (org-global-tags-completion-table (org-agenda-files))))
                 (completing-read "Entries not tagged: "
                                   org-last-tags-completion-table
                                   nil t nil nil "weekly")))
          (start (org-read-date nil t nil "Start date"
                                 (time-subtract (current-time) (days-to-time 7))))
          (end (org-read-date nil t nil "End date")))
     (list tag start end)))
  (let* ((start-day (time-to-days start))
         (end-day (time-to-days end))
         (org-agenda-skip-function
          (lambda ()
            (let ((date (pc/entry-date-at-point)))
              (unless (and date (<= start-day date end-day))
                (save-excursion (or (outline-next-heading) (goto-char (point-max))) (point)))))))
    (org-tags-view nil (concat "-" tag)))
  (let ((inhibit-read-only t))
    (add-text-properties
     (point-min) (point-max)
     (list 'org-redo-cmd `(pc/review-weekly-candidates ,tag ',start ',end)))))

(defun pc/aggregate-subtree-tags ()
  "Set the tags on the headline at point to the union of its own
tags and every tag used on any headline within its subtree (own
tags only, not each entry's inherited ones -- inheritance would
otherwise pull in unrelated ancestor tags from outside the subtree).

Meant for weekly posts built by `pc/create-weekly': tags on the
entries it collected often change as the post is edited afterward,
so this is called by hand once editing is done, not automatically
from `pc/create-weekly' itself."
  (interactive)
  (unless (org-at-heading-p) (org-back-to-heading t))
  (let (tags)
    (save-excursion
      (org-map-entries
       (lambda () (setq tags (append (org-get-tags nil t) tags)))
       nil 'tree))
    (org-set-tags (delete-dups tags))))

(defvar pc/blog-image-directory "~/Pictures/blog/"
  "Where `pc/rename-blog-image-link' keeps the photos used in posts.")

(defvar pc/hugo-image-directory
  "~/code/my-repos/punchagan.muse-amuse.in/static/ox-hugo/"
  "Where ox-hugo puts the images of published posts.")

(defun pc/slugify (title)
  "Return TITLE as a lower case, hyphenated file name."
  (let ((slug (replace-regexp-in-string "['’]" "" (downcase title))))
    (string-trim (replace-regexp-in-string "[^[:alnum:]]+" "-" slug)
                 "-+" "-+")))

(defun pc/rename-blog-image-link (title name)
  "Move the image linked at point to NAME, and give it TITLE.
It goes to `pc/blog-image-directory', keeping its extension, and the link
is updated.  A non-blank TITLE becomes the :alt and :title in an
#+ATTR_HTML line above the link.  Interactively, NAME starts out as a slug
of TITLE.  Meant for the photo thumbnails in the picks.org that `weekly
picks' writes: that folder is temporary, so rename a photo by what it
shows and it is kept, then copy the (now updated) link into a draft post.
ox-hugo copies images by basename, so a name already used by a post is
refused."
  (interactive
   (let* ((title (read-string "Title: "))
          (name (read-string "File name (no extension): "
                             (pc/slugify title))))
     (list title name)))
  (let ((link (org-element-context))
        (title (string-trim title)))
    (unless (and (eq (org-element-type link) 'link)
                 (equal (org-element-property :type link) "file"))
      (user-error "Not on a file link"))
    (when (or (string-blank-p name) (string-search "/" name))
      (user-error "Give a plain file name"))
    (let* ((old (expand-file-name (org-element-property :path link)))
           (file (concat name "." (file-name-extension old)))
           (new (expand-file-name file pc/blog-image-directory))
           (beg (org-element-property :begin link))
           (end (- (org-element-property :end link)
                   (org-element-property :post-blank link)))
           (prefix (save-excursion
                     (goto-char beg)
                     (buffer-substring-no-properties
                      (line-beginning-position) beg)))
           (bullet (string-match
                    "\\`\\([ \t]*\\)\\(?:[-+]\\|[0-9]+[.)]\\)[ \t]+\\'" prefix))
           (indent (cond (bullet (concat (match-string 1 prefix) "  "))
                         ((string-blank-p prefix) prefix))))
      (unless (or indent (string-empty-p title))
        (user-error "Put the link on its own line to give it a title"))
      (unless (file-exists-p old) (user-error "%s does not exist" old))
      (when (file-exists-p new) (user-error "%s already exists" new))
      (when (file-exists-p (expand-file-name file pc/hugo-image-directory))
        (user-error "A post already has an image called %s" file))
      (make-directory (file-name-directory new) t)
      (rename-file old new)
      (save-excursion
        (delete-region beg end)
        (goto-char beg)
        (insert (format "[[file:%s]]" (abbreviate-file-name new)))
        (unless (string-empty-p title)
          (goto-char beg)
          (if bullet
              (progn (delete-horizontal-space)
                     (insert "\n" indent))
            ;; Drop an earlier ATTR_HTML line, keeping other attributes.
            (forward-line 0)
            (save-excursion
              (let ((case-fold-search t))
                (while (and (zerop (forward-line -1))
                            (looking-at-p "[ \t]*#\\+attr_"))
                  (when (looking-at-p "[ \t]*#\\+attr_html:")
                    (delete-region (point) (line-beginning-position 2))))))
            (back-to-indentation))
          (insert (format "#+ATTR_HTML: :alt %s :title %s\n%s"
                          title title indent))))
      (org-link-preview-clear))))

(use-package! image-triage
  :commands (image-triage-directory image-triage-tree))

(defun pc/journal-file-for-time (time)
  "Return the journal file that should hold an entry dated TIME.
Every year's entries go to their own journal-<year>.org."
  (expand-file-name
   (format-time-string "journal-%Y.org" time)
   org-directory))

(defun pc/current-journal-file ()
  "Return the journal file for the current year, for use as an
`org-capture-templates' file target."
  (pc/journal-file-for-time (current-time)))

(defun pc/org-refile-subtree-to-journal ()
  "Refile a subtree to the journal datetree matching its CREATED timestamp.
Entries are filed to journal-<year>.org matching their year. Any TODO
keyword is stripped first -- journal entries are notes, not tasks."
  (interactive)
  (let ((entry-date (org-entry-get nil "CREATED" t)))
    (when entry-date
      (org-todo "")
      (let* ((time (apply #'encode-time (org-parse-time-string entry-date)))
             (journal-file (pc/journal-file-for-time time))
             (journal-buf (find-file-noselect journal-file)))
        (org-cut-subtree)
        ;; Set the continuation position when this function is called from org-map-entries
        (setq org-map-continue-from (point))
        (save-mark-and-excursion
          (set-buffer journal-buf)
          ;; Defensive: the buffer may already be open and narrowed from
          ;; something else (e.g. `pc/goto-today-journal'), which would
          ;; confuse `org-datetree-find-date-create' into operating
          ;; within the wrong region.
          (widen)
          (org-datetree-find-date-create
           (calendar-gregorian-from-absolute (time-to-days time)))
          (org-narrow-to-subtree)
          (org-show-subtree)
          (org-end-of-subtree t)
          (newline)
          (goto-char (point-max))
          (org-paste-subtree 4)
          (widen)
          (save-buffer))))))

  (defun pc/org-refile-inbox ()
    (interactive)
    (require 'dash)
    (require 's)
    (org-map-entries
     #'pc/org-refile-subtree-to-journal
     nil
     (-filter (lambda (x) (or (s-contains? "Inbox.org" x)
                               (s-contains? "Mobile.org" x)))
              (org-agenda-files))))

  (defun pc/org-todo-keywords-for-orgzly ()
    "Return the first `org-todo-keywords' sequence as an Orgzly-style
\"pref_key_states\" string: keywords space-separated, fast-select
\"(letter)\" suffixes stripped, \"|\" kept as the not-done/done divider."
    (mapconcat (lambda (kw) (replace-regexp-in-string "(.*)" "" kw))
               (cdar org-todo-keywords)
               " "))

  (defun pc/update-orgzly-settings (&optional new-note-state)
    "Update pref_key_states and pref_key_new_note_state in
orgzly-settings.org to match the current `org-todo-keywords', instead
of letting Orgzly's own copy silently drift out of sync. Everything
else in the settings JSON is left untouched. NEW-NOTE-STATE (default
\"DRAFT\") becomes Orgzly's default state for notes created in the app."
    (interactive
     (list (read-string "Default state for new Orgzly notes: " nil nil "DRAFT")))
    (let* ((file (expand-file-name "orgzly-settings.org" org-directory))
           (states (pc/org-todo-keywords-for-orgzly))
           (new-note-state (or new-note-state "DRAFT")))
      (with-current-buffer (find-file-noselect file)
        (save-excursion
          (goto-char (point-min))
          (unless (re-search-forward "^{\"settings\":" nil t)
            (user-error "No settings JSON found in %s" file))
          (goto-char (match-beginning 0))
          (let* ((json-start (point))
                 (json-end (line-end-position))
                 (data (json-parse-string
                        (buffer-substring-no-properties json-start json-end))))
            (puthash "pref_key_states" states (gethash "settings" data))
            (puthash "pref_key_new_note_state" new-note-state (gethash "settings" data))
            (delete-region json-start json-end)
            (goto-char json-start)
            (insert (json-serialize data))
            (json-pretty-print json-start (point))))
        (save-buffer))
      (message "Updated Orgzly settings: states=\"%s\", new-note-state=\"%s\""
               states new-note-state)))

(require 'org-crypt)

(after! org
  (require 'org-bookmark-heading))

(defun pc/elfeed-web-webid-seed ()
  "Return a persistent seed for elfeed-web's webids, creating it if needed."
  (let ((file (expand-file-name "elfeed-web-webid-seed" doom-data-dir)))
    (unless (file-exists-p file)
      (make-directory (file-name-directory file) t)
      (with-file-modes #o600
        (write-region (secure-hash 'sha256 'iv-auto 64) nil file nil 'silent)))
    (with-temp-buffer
      (insert-file-contents file)
      (string-trim (buffer-string)))))

(use-package! elfeed-web
  :defer t
  :commands (elfeed-web-start)
  :init
  (setq elfeed-web-webid-seed (pc/elfeed-web-webid-seed)
        ;; Serve Elfeed Offline (built with `dune build -w @web/dist') instead
        ;; of elfeed-web's default UI
        elfeed-web-data-root
        (expand-file-name "~/code/my-repos/elfeed-offline/_build/default/web/dist/")))

(defun pc/elfeed-web-ensure-started ()
  "Start the elfeed-web server, unless it is already running.
`elfeed-web-start' restarts a running server, so don't call it blindly."
  (require 'elfeed-web)
  (unless (and elfeed-web-enabled (httpd-running-p))
    (elfeed-web-start)))

;; Opening elfeed (M-x elfeed) also starts the web server, so Elfeed Offline
;; can be used without a separate `elfeed-web-start'.
(add-hook 'elfeed-search-mode-hook #'pc/elfeed-web-ensure-started)

(map! :after elfeed
      :map elfeed-show-mode-map
      "q" #'+rss/delete-pane)

(defun pc/set-elfeed-feeds ()
  "Set elfeed-feeds from the org file."
  (interactive)
  (rmh-elfeed-org-process rmh-elfeed-org-files rmh-elfeed-org-tree-id))

(defvar elfeed-user-agent)

(defvar pc/elfeed-user-agents '(("isignal.in" . "curl/8.5.0"))
  "Alist of (DOMAIN . USER-AGENT) overriding `elfeed-user-agent'.")

(defun pc/elfeed-with-site-user-agent (fn url &rest args)
  "Call FN with URL and ARGS, using the user agent configured for URL's domain."
  (let* ((host (or (url-host (url-generic-parse-url url)) ""))
         (match (seq-find (lambda (site)
                            (or (string= host (car site))
                                (string-suffix-p (concat "." (car site)) host)))
                          pc/elfeed-user-agents))
         (elfeed-user-agent (if match (cdr match) elfeed-user-agent)))
    (apply fn url args)))

(advice-add 'elfeed--fetch-url-curl :around #'pc/elfeed-with-site-user-agent)

(defun pc/elfeed-skip-leading-whitespace (&rest _)
  "Move point past any whitespace before the start of a feed."
  (skip-chars-forward " \t\r\n"))

(advice-add 'elfeed--update-feed-parse :before #'pc/elfeed-skip-leading-whitespace)

(defvar pc/elfeed-db-save-timer nil
  "Timer for debounced elfeed database saves.")

(defun pc/elfeed-db-git (&rest args)
  "Run git with ARGS for the elfeed backup; non-nil on success."
  (eql 0 (apply #'call-process "git" nil "*elfeed-db-backup*" nil args)))

(defun pc/elfeed-db-save-and-backup ()
  "Save the elfeed database and commit to git.
Warn, rather than skip silently, when the backup can't happen."
  (when (and (boundp 'elfeed-db) elfeed-db)
    (elfeed-db-save)
    (let ((default-directory (file-name-as-directory elfeed-db-directory)))
      (cond
       ((not (file-exists-p ".git"))
        (display-warning 'elfeed-db-backup
                         (format "Not backed up: no git repo in %s" default-directory)))
       ((not (and (pc/elfeed-db-git "add" "-A")
                  ;; Nothing staged is fine; there may still be commits to push.
                  (or (pc/elfeed-db-git "diff" "--cached" "--quiet")
                      (pc/elfeed-db-git "commit" "-m" "auto-backup"))
                  (pc/elfeed-db-git "push" "origin" "main")))
        (display-warning 'elfeed-db-backup
                         "Backup failed; see the *elfeed-db-backup* buffer"))))))

(defun pc/elfeed-db-save-soon ()
  "Schedule a database save after 10 seconds of idle."
  (interactive)
  (when pc/elfeed-db-save-timer
    (cancel-timer pc/elfeed-db-save-timer))
  (setq pc/elfeed-db-save-timer
        (run-with-idle-timer 10 nil #'pc/elfeed-db-save-and-backup)))

;; Save and backup when tags change (covers elfeed-web usage)
(add-hook 'elfeed-tag-hooks   (lambda (&rest _) (pc/elfeed-db-save-soon)))
(add-hook 'elfeed-untag-hooks (lambda (&rest _) (pc/elfeed-db-save-soon)))

;; Save and backup when new entries are added
(add-hook 'elfeed-db-update-hook #'pc/elfeed-db-save-soon)

(use-package! org-contacts
  :defer t)

(add-to-list 'auto-mode-alist '("\\.org\\.txt\\'" . org-mode))

(after! org
  (setq org-contacts-files
        `(,(expand-file-name "contacts.org" org-directory))))

(use-package! howdy
  :custom
  (howdy-max-contacts 0)
  :bind
  (:map org-agenda-mode-map
        ("C-c H" . howdy-agenda-contacted)
        ("C-c U" . howdy-agenda-untrack-contact)))

(defvar pc/howdy-wa-import-interval (* 4 60 60)
  "Seconds between WhatsApp imports.")

(defvar pc/howdy-wa-import-idle (* 5 60)
  "Seconds Emacs should be idle before a WhatsApp import.")

(defvar pc/howdy-wa-import-last nil
  "When the last scheduled WhatsApp import started, or nil.")

(defvar pc/howdy-wa-import-timer nil
  "Timer that checks whether a WhatsApp import is due.")

(defun pc/howdy-wa-import-if-due ()
  "Import from WhatsApp if Emacs is idle and the last import is old enough."
  (let ((idle (current-idle-time)))
    (when (and idle
               (>= (float-time idle) pc/howdy-wa-import-idle)
               (or (not pc/howdy-wa-import-last)
                   (>= (float-time (time-since pc/howdy-wa-import-last))
                       pc/howdy-wa-import-interval)))
      (setq pc/howdy-wa-import-last (current-time))
      (howdy-wa-import nil t))))

(when (timerp pc/howdy-wa-import-timer)
  (cancel-timer pc/howdy-wa-import-timer))
(setq pc/howdy-wa-import-timer
      (run-with-timer 300 300 #'pc/howdy-wa-import-if-due))

(use-package! org-novelist
  :defer t
  :commands (org-novelist-new-story
             org-novelist-new-chapter
             org-novelist-destroy-chapter
             org-novelist-rename-chapter
             org-novelist-new-character
             org-novelist-destroy-character
             org-novelist-rename-character
             org-novelist-new-prop
             org-novelist-destroy-prop
             org-novelist-rename-prop
             org-novelist-new-place
             org-novelist-destroy-place
             org-novelist-rename-place
             org-novelist-update-references
             org-novelist-rename-story
             org-novelist-export-story
             org-novelist-link-to-story
             org-novelist-unlink-from-story
             org-novelist-toggle-automatic-referencing)
  :custom
    (org-novelist-author "Puneeth Chaganti")  ; The default author name to use when exporting a story. Each story can also override this setting
    (org-novelist-author-email "punchagan@muse-amuse.in")  ; The default author contact email to use when exporting a story. Each story can also override this setting
    (org-novelist-automatic-referencing-p nil)  ; Set this variable to 't' if you want Org Novelist to always keep note links up to date. This may slow down some systems when operating on complex stories. It defaults to 'nil' when not set
  :bind (("C-c n n s" . org-novelist-new-story))
  :config
  (map! :map org-novelist-mode-map
        "C-c n n c" #'org-novelist-new-chapter
        "C-c n d c" #'org-novelist-destroy-chapter
        "C-c n r c" #'org-novelist-rename-chapter
        "C-c n n a" #'org-novelist-new-character
        "C-c n d a" #'org-novelist-destroy-character
        "C-c n r a" #'org-novelist-rename-character
        "C-c n n p" #'org-novelist-new-prop
        "C-c n d p" #'org-novelist-destroy-prop
        "C-c n r p" #'org-novelist-rename-prop
        "C-c n n l" #'org-novelist-new-place
        "C-c n d l" #'org-novelist-destroy-place
        "C-c n r l" #'org-novelist-rename-place
        "C-c n u"   #'org-novelist-update-references
        "C-c n r s" #'org-novelist-rename-story
        "C-c n e"   #'org-novelist-export-story
        "C-c n l l" #'org-novelist-link-to-story
        "C-c n l u" #'org-novelist-unlink-from-story
        "C-c n t"   #'org-novelist-toggle-automatic-referencing))

(with-eval-after-load 'ox-latex
  (add-to-list 'org-latex-classes
               '("novel"
                 "\\documentclass[11pt]{book}"
                 ("\\chapter{%s}" . "\\chapter*{%s}")
                 ("\\section{%s}" . "\\section*{%s}")
                 ("\\subsection{%s}" . "\\subsection*{%s}")
                 ("\\subsubsection{%s}" . "\\subsubsection*{%s}"))))

(with-eval-after-load 'ox-latex
  (add-to-list 'org-latex-classes
               '("manuscript"
                 "\\documentclass[12pt]{book}
\\usepackage[margin=1in]{geometry}
\\usepackage{times}
\\usepackage{setspace}
\\usepackage{etoolbox}
\\usepackage{fancyhdr}
\\usepackage{titlesec}
\\doublespacing
\\setlength{\\parindent}{0.5in}
\\setlength{\\parskip}{0pt}
\\newcommand{\\authorsurname}{Surname}
\\newcommand{\\titleword}{TITLE}
\\pagestyle{fancy}
\\fancyhf{}
\\fancyhead[R]{\\authorsurname\\ / \\titleword\\ / \\thepage}
\\renewcommand{\\headrulewidth}{0pt}
\\makeatletter
\\patchcmd{\\chapter}{\\thispagestyle{plain}}{\\thispagestyle{fancy}}{}{}
\\makeatother
\\titleformat{\\chapter}[block]{\\normalfont\\centering\\large}{}{0pt}{}
\\titlespacing*{\\chapter}{0pt}{0.35\\textheight}{40pt}"
                 ("\\chapter{%s}" . "\\chapter*{%s}")
                 ("\\section{%s}" . "\\section*{%s}"))))

(defvar pc/irc-nick "punchagan"
  "My nick on Libera.Chat.")

(defun pc/irc-sasl-password (host)
  "Return the auth-source password for `pc/irc-nick' on HOST, or nil."
  (when-let* ((match (car (auth-source-search :host host :user pc/irc-nick :max 1)))
              (secret (plist-get match :secret)))
    (if (functionp secret) (funcall secret) secret)))

(after! circe
  (set-irc-server! "irc.libera.chat"
    `(:tls t
      :port 6697
      :nick ,pc/irc-nick
      :user ,pc/irc-nick
      :sasl-username ,pc/irc-nick
      :sasl-password pc/irc-sasl-password
      :channels ("#emacs" "#org-mode" "#emacsconf" "#emacs-social" "#emacs-til"))))

(map! :leader :desc "IRC (Libera.Chat)" "o I" #'=irc)
