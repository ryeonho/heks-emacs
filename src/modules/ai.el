;;; ai.el --- AI configuration for Emacs -*- lexical-binding: t -*-

;; Copyright © Josep Bigorra <jjbigorra@gmail.com>

;; heks-emacs is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; heks-emacs is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with heks-emacs.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; AI configuration for Emacs

;;; Code:

(use-package gptel
  :ensure t
  :after (f)
  :config
  (setq
   gptel-model 'gemini-pro
   gptel-backend (gptel-make-gemini "Gemini"
                   :key (lambda() (f-read-text "~/.secrets/gemini"))
                   :stream t)))

;; Provides an interactive AI coding assistant within Emacs.
(use-package eca
  :ensure t)

;; Agent Shell with Hermes ACP.
(use-package agent-shell
  :ensure t
  :commands agent-shell-hermes-start-agent
  :config
  ;; Avoid system-sleep/logind warnings on this host.
  (setq agent-shell-inhibit-system-sleep nil
        agent-shell-show-config-icons t))

(use-package shell-maker
  :ensure t)

(with-eval-after-load 'agent-shell-hermes
  (setq agent-shell-hermes-acp-command
        (list (or (executable-find "hermes") "hermes") "acp")))

(provide 'heks-emacs/ai)

;;; ai.el ends here
