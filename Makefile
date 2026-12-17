SHELL = /bin/sh
INSTALL ?= install

DESTDIR ?=
prefix ?= /usr/local
datarootdir ?= $(prefix)/share
mandir ?= $(datarootdir)/man

man0dir ?= $(mandir)/man0
man7dir ?= $(mandir)/man7

DISTDIR = hxs-man-pages-$(shell cat VERSION)
DISTFILE = $(DISTDIR).tar.xz

all:
	@echo "run 'make install' to install hxs-man-pages"

install:
	$(INSTALL) -d "$(DESTDIR)$(man0dir)" "$(DESTDIR)$(man7dir)"

	$(INSTALL) -m 644 "man/man0/hxs-intro.0" "$(DESTDIR)$(man0dir)/hxs-intro.0"
	$(INSTALL) -m 644 "man/man7/tracker.7" "man/man7/hxs-hier.7" "$(DESTDIR)$(man7dir)/tracker.7"


dist:
	mkdir "$(DISTDIR)"
	cp -r man/ CHANGELOG.md CONTRIBUTING.md README.md VERSION Makefile LICENSE "$(DISTDIR)"
	tar czf "$(DISTFILE)" "$(DISTDIR)"
	$(RM) -r "$(DISTDIR)"

.PHONY: all install dist
