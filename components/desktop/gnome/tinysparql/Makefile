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

BUILD_STYLE=		meson
USE_DEFAULT_TEST_TRANSFORMS=	yes

include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		tinysparql
HUMAN_VERSION=		3.12.0
COMPONENT_SUMMARY=	TinySPARQL (Tracker 3) - SPARQL triple store library
COMPONENT_ARCHIVE_HASH=	\
	sha256:40e3e3ae9811ae07a94ac7dfe8259f218679ebb1c9bc98d7ab345b2405926b57
COMPONENT_FMRI=		library/gnome/tinysparql
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Libraries
COMPONENT_LICENSE=	LGPL-2.1-or-later AND GPL-2.0-or-later AND BSD-3-Clause

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# The project compiles with -std=c99, which hides memmem() in the illumos
# headers
CFLAGS +=		-D__EXTENSIONS__
# The library runs queries in threads; illumos <errno.h> gives every thread
# its own errno only with _REENTRANT
CFLAGS +=		-D_REENTRANT

# -Ddocs=false: with docs enabled, meson builds tracker-docgen (even though
# the tarball ships the API reference pre-built), and tracker-docgen links
# with the GNU ld option --disable-new-dtags that the illumos linker does not
# know
CONFIGURE_OPTIONS +=	-Ddocs=false
CONFIGURE_OPTIONS +=	-Dsystemd_user_services=false
# libstemmer is not packaged; the copy in subprojects/ is built in
CONFIGURE_OPTIONS +=	-Dstemmer=disabled
CONFIGURE_OPTIONS +=	-Dunicode_support=icu
# -Dbuiltin_modules=true: link the full-text search word parser (ICU word
# breaking and libstemmer stemming, used by the SQLite FTS5 tokenizer) into
# libtinysparql.  Without it the parser is a separate module, and the code that
# loads it compiles the build directory into libtinysparql and tinysparql-sql.
CONFIGURE_OPTIONS +=	-Dbuiltin_modules=true

# GNU tools first: symlink-libtracker-sparql.sh (meson install) uses
# "find -type f,l" (fixed upstream in
# https://gitlab.gnome.org/GNOME/tinysparql/-/merge_requests/838), and the
# tests use "diff -uZ" and take the "No differences encountered" line of
# illumos diff for a difference
PATH =	$(PATH.gnu)

# The Tracker portal serves Flatpak sandboxes, which OpenIndiana does not have
COMPONENT_POST_INSTALL_ACTION += $(RM) $(PROTOUSRLIBEXECDIR)/tinysparql-xdg-portal-3 ;
COMPONENT_POST_INSTALL_ACTION += $(RM) $(PROTOUSRSHAREDIR)/dbus-1/services/org.freedesktop.portal.Tracker.service ;
COMPONENT_POST_INSTALL_ACTION += $(RM) $(PROTOUSRSHAREMAN1DIR)/tinysparql-xdg-portal-3.1 ;

# helper target
update-license-file: patch
	( \
		printf -- '--- COPYING ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING ; \
		printf -- '--- COPYING.LGPL ----------------------------------------------------------\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING.LGPL ; \
		printf -- '--- COPYING.GPL -----------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING.GPL ; \
		printf -- '\n\n--- subprojects/libstemmer_c-3.0.1/COPYING -------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/subprojects/libstemmer_c-3.0.1/COPYING \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# Most tests talk to a D-Bus session bus; run them in a private one.
TEST_REQUIRED_PACKAGES +=	system/library/dbus
COMPONENT_TEST_CMD :=	/usr/bin/dbus-run-session -- $(COMPONENT_TEST_CMD)

# Build time dependency (manual pages)
REQUIRED_PACKAGES +=	text/asciidoc

# Auto-generated dependencies
REQUIRED_PACKAGES += $(ICU_LIBRARY_PKG)
REQUIRED_PACKAGES += database/sqlite-3
REQUIRED_PACKAGES += developer/icu
REQUIRED_PACKAGES += library/desktop/json-glib
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/libsoup3
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += system/network/avahi
