PREFIX ?= /usr/local

all:
	cargo build --release

install: all
	install -d $(DESTDIR)$(PREFIX)/bin
	install -m 755 target/release/grt $(DESTDIR)$(PREFIX)/bin/grt

clean:
	cargo clean

.PHONY: all install clean
