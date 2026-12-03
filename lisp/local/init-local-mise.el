;;; init-local-mise.el --- Per-buffer mise environment -*- lexical-binding: t -*-
;;; Commentary:

;; Give each buffer the env from `mise env' for its directory (root
;; mise.toml [env], cluster mise.toml, sops secrets), replacing envrc for
;; projects that have dropped .envrc.  envrc-global-mode stays on for
;; projects that still use direnv; mise skips those buffers so only one
;; package sets each buffer's environment.

;;; Code:

(when (maybe-require-package 'mise)
  (defun scotte/mise-exclude-p ()
    "Skip mise.el's default exclusions and buffers under an .envrc."
    (or (mise-default-exclude)
        (locate-dominating-file default-directory ".envrc")))
  (setq mise-exclude-predicate #'scotte/mise-exclude-p)
  (add-hook 'after-init-hook #'global-mise-mode))

(provide 'init-local-mise)
;;; init-local-mise.el ends here
