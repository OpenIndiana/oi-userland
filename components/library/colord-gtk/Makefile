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

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		colord-gtk
COMPONENT_VERSION=	0.3.1
COMPONENT_PROJECT_URL=	https://www.freedesktop.org/software/colord/
COMPONENT_SUMMARY=	colord-gtk - GTK integration for colord
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH=	\
	sha256:c176b889b75630a17f4e3d7ef24c09a3e12368e633496087459c8b53ac3a122d
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)releases/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		library/desktop/colord-gtk
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_LICENSE=	LGPL-2.1-or-later AND GPL-2.0-or-later

# Both tests (colord-test-private for GTK 3, colord-gtk4-test-private for
# GTK 4) open windows on an X display, and /colord/window asks the colord
# daemon on the system bus for the ICC profile of the monitor the window is
# on.  That needs a display and a colord that knows that monitor (it learns
# about monitors from gnome-settings-daemon), which a build does not have.
TEST_TARGET=		$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# helper target
# The libraries are LGPL-2.1-or-later, cd-convert is GPL-2.0-or-later.  The
# tarball has only the LGPL 3 text, so both notices are taken from the
# source files.
update-license-file: patch
	( \
		printf -- '--- COPYING ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING ; \
		printf '\n\n--- libcolord-gtk/cd-window.c ---------------------------------------------\n\n' ; \
		$(GSED) -n -e '3,19{s/^ \*//;s/^ //;p}' $(SOURCE_DIR)/libcolord-gtk/cd-window.c ; \
		printf '\n\n--- client/cd-convert.c ---------------------------------------------------\n\n' ; \
		$(GSED) -n -e '3,19{s/^ \*//;s/^ //;p}' $(SOURCE_DIR)/client/cd-convert.c \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# man/meson.build needs the namespaced DocBook XSL stylesheets (xsl-ns),
# which OpenIndiana does not have
CONFIGURE_OPTIONS +=	-Dman=false

# colord's headers include lcms2.h
REQUIRED_PACKAGES +=	library/lcms2

# Auto-generated dependencies
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += service/image/colord
REQUIRED_PACKAGES += system/library
