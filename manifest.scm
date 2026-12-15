;; grt — development environment manifest for use with `guix shell`.
;; Copyright © 2026 kunqa <kunqa@disroot.org>
;;
;; This file is part of grt.
;;
;; grt is free software: you can redistribute it and/or modify it
;; under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.
;;
;; grt is distributed in the hope that it will be useful, but WITHOUT
;; ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
;; or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public
;; License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with grt.  If not, see <https://www.gnu.org/licenses/>.
;;
;; Usage:
;;   guix shell -m manifest.scm -- cargo build --release
;;   guix shell -m manifest.scm -- make
;;   guix shell -m manifest.scm -- make install PREFIX=~/.local

(specifications->manifest
 '(;; Build tools
   "rust"
   "pkg-config"
   "gcc-toolchain"
   "make"

   ;; Runtime: translation backend
   "translate-shell"

   ;; Runtime: graphics stack (both Wayland and X11 covered)
   "fontconfig"
   "freetype"
   "mesa"
   "vulkan-loader"

   ;; Wayland
   "wayland"
   "wayland-protocols"
   "libxkbcommon"

   ;; X11
   "libx11"
   "libxcb"
   "libxcursor"
   "libxi"
   "libxrandr"))
