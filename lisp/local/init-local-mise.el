;;; init-local-mise.el --- Per-buffer mise environment -*- lexical-binding: t -*-
;;; Commentary:

;; Give each buffer the env from `mise env' for its directory (root
;; mise.toml [env], cluster mise.toml, sops secrets), replacing envrc for
;; projects that have dropped .envrc.  envrc-global-mode stays on for
;; projects that still use direnv; mise skips those buffers so only one
;; package sets each buffer's environment.

;;; Code:

(defvar scotte/mise-ignored-dirs
  '("~/Development/PublicRepos/"
    "~/.local/share/chezmoi"
    )
  "Directories whose buffers mise.el leaves alone.
For untrusted projects: without this, mise.el asks to trust them on
every new buffer (each dired navigation).")

(when (maybe-require-package 'mise)
  (defun scotte/mise-ignored-dir-p ()
    "Return non-nil if `default-directory' is under `scotte/mise-ignored-dirs'."
    (let ((dir (file-truename default-directory)))
      (seq-some (lambda (d) (file-in-directory-p dir (file-truename d)))
                scotte/mise-ignored-dirs)))

  (defun scotte/mise-exclude-p ()
    "Skip mise.el's defaults, buffers under an .envrc, and ignored dirs."
    (or (mise-default-exclude)
        (locate-dominating-file default-directory ".envrc")
        (scotte/mise-ignored-dir-p)))
  (setq mise-exclude-predicate #'scotte/mise-exclude-p)
  (add-hook 'after-init-hook #'global-mise-mode))

(provide 'init-local-mise)
;;; init-local-mise.el ends here
