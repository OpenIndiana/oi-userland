#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"), version 1.0.
# You may only use this file in accordance with the terms of version
# 1.0 of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source.  A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2026 isoriano1968
#

# The output is named with a relative path: illumos ld records the name as
# given in a FILE symbol and in .dynstr, so no build path ends up there.

fstyp.so.1: fstyp-apfs.c
	$(CC) $(CFLAGS) -shared -fPIC -Wall -o $@ $< $(LDFLAGS) -lnvpair -lc

install: fstyp.so.1
	$(INSTALL) -D -m 0555 fstyp.so.1 $(DESTDIR)/usr/lib/fs/apfs/fstyp.so.1
