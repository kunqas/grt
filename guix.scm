;;; grt — minimalist GUI translator built on translate-shell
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

;; Build and install from this checkout:
;;   guix build -f guix.scm
;;   guix install -f guix.scm
;; The package itself lives in guix/grt/packages/grt.scm, which is the
;; module the Guix channel exposes.  This file only swaps the source for
;; the local tree so that uncommitted changes are picked up.

(eval-when (expand load eval)
  (let ((dir (string-append (dirname (current-filename)) "/guix")))
    (unless (member dir %load-path)
      (set! %load-path (cons dir %load-path)))
    (unless (member dir %load-compiled-path)
      (set! %load-compiled-path (cons dir %load-compiled-path)))))

(use-modules (guix gexp)
             (guix packages)
             (grt packages grt))

(define this-dir (dirname (current-filename)))

(package
 (inherit grt)
 (source (local-file this-dir "grt-checkout"
                     #:recursive? #t
                     #:select? (lambda (file stat)
                                 (not (or (string-contains file "/target")
                                          (string-contains file "/.git/")))))))
