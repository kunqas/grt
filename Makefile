# grt — minimalist GUI wrapper around translate-shell
# Copyright © 2026 kunqa <kunqa@disroot.org>

# This file is part of grt.

# grt is free software: you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.

# grt is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
# or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public
# License for more details.

# You should have received a copy of the GNU General Public License
# along with grt.  If not, see <https://www.gnu.org/licenses/>.

PREFIX ?= /usr/local

all:
	cargo build --release

install: all
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 755 target/release/grt $(DESTDIR)$(PREFIX)/bin/grt

clean:
	cargo clean

.PHONY: all install clean
