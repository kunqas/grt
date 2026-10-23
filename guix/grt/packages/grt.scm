;;; grt — minimalist GUI wrapper around translate-shell
;;; Copyright © 2026 kunqa <kunqa@disroot.org>

;;; This file is part of grt.

;;; grt is free software: you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation, either version 3 of the License, or
;;; (at your option) any later version.

;;; grt is distributed in the hope that it will be useful, but WITHOUT
;;; ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
;;; or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public
;;; License for more details.

;;; You should have received a copy of the GNU General Public License
;;; along with grt.  If not, see <https://www.gnu.org/licenses/>.

;; Package definition and crate registry for use as a Guix channel.
;; Consumed by guix.scm (local build) and by (grt packages grt).

(define-module (grt packages grt)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix build-system cargo)
  #:use-module (guix git-download)
  #:use-module (gnu packages)
  #:use-module (gnu packages dictionaries)
  #:use-module (gnu packages fontutils)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages freedesktop)
  #:use-module (gnu packages gl)
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages xorg)
  #:use-module (grt packages crates)
  #:export (grt))

(define-public grt
  (package
    (name "grt")
    (version "0.1.0")
    (source
     ;; The channel build fetches from the git remote; `guix build -f
     ;; guix.scm' overrides this with a local-file.  Update the hash
     ;; after tagging a release with `guix hash -rx .'
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://codeberg.org/kunqa/grt.git")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256 (base32 "047d3azx9j5y9h9lg76qnayn884m0g6lim54f51wndivsmpj11kz"))))
    (build-system cargo-build-system)
    (arguments
     (list #:tests? #f
           #:phases
           #~(modify-phases %standard-phases
               (add-before 'check-for-pregenerated-files 'remove-winapi-binaries
                 (lambda _
                   (for-each delete-file
                             (filter (lambda (f)
                                       (or (string-suffix? ".a" f)
                                           (string-suffix? ".lib" f)
					   (string-suffix? ".dll" f)))
                                     (find-files ".")))))
               (add-after 'install 'wrap-program
                 (lambda* (#:key inputs #:allow-other-keys)
                   (let ((libs (string-join
                                (map (lambda (name)
                                       (string-append
                                        (assoc-ref inputs name) "/lib"))
                                     '("wayland" "libxkbcommon" "mesa" "libx11"
                                       "libxcb" "libxcursor" "libxi"
                                       "libxrandr"))
                                ":"))
                         (trans-bin (string-append (assoc-ref inputs "translate-shell") "/bin")))
                     (wrap-program (string-append #$output "/bin/grt")
                       `("LD_LIBRARY_PATH" ":" prefix (,libs))
                       `("PATH" ":" prefix (,trans-bin)))))))))
    (native-inputs (list pkg-config))
    (inputs
     (append (list translate-shell fontconfig freetype
                   wayland libxkbcommon mesa
                   libx11 libxcb libxcursor libxi libxrandr)
             (lookup-grt-inputs 'grt)))
    (home-page "https://codeberg.org/kunqa/grt")
    (synopsis "Minimalist GUI wrapper over translate-shell")
    (description
     "grt is a minimalist GUI wrapper for translate-shell, written in Rust using egui. The window always hangs on top of the others and is designed to translate words between 2 selected languages.")
    (license license:gpl3+)))
