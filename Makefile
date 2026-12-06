# Copyright (C) 2026 Bob Rosbag <mail@bobrosbag.nl>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# rt-launcher - install targets
#
#   make install     install rt-launcher and its desktop entry
#   make uninstall   remove them
#   make check       syntax check (python3 -m py_compile)
#
# Variables: PREFIX (default /usr/local), DESTDIR (staged installs).

PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
APPDIR ?= $(PREFIX)/share/applications

INSTALL ?= install
PYTHON  ?= python3

.PHONY: all install uninstall check

all:
	@:

install:
	$(INSTALL) -d $(DESTDIR)$(BINDIR) $(DESTDIR)$(APPDIR)
	$(INSTALL) -m 0755 rt-launcher $(DESTDIR)$(BINDIR)/
	$(INSTALL) -m 0644 rt-launcher.desktop $(DESTDIR)$(APPDIR)/

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/rt-launcher $(DESTDIR)$(APPDIR)/rt-launcher.desktop

check:
	$(PYTHON) -c 'import ast, sys; ast.parse(open(sys.argv[1]).read(), sys.argv[1])' rt-launcher
