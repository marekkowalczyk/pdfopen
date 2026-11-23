PREFIX ?= /usr/local
BINDIR := $(PREFIX)/bin

.PHONY: install uninstall test hooks

install:
	ln -sf "$(CURDIR)/pdfopen" "$(BINDIR)/pdfopen"

uninstall:
	rm -f "$(BINDIR)/pdfopen"

test:
	bats tests/pdfopen.bats

hooks:
	bash hooks/install.sh
