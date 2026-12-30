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

# Both tests open windows, so they need an X server.  Its screen must be
# 24 bit: Xvfb 1.19 starts with 8 bit by default, and GTK 4 cannot draw on
# that (gdk_cairo_format_for_content() fails in the X11 backend).
TEST_REQUIRED_PACKAGES +=	x11/server/xvfb
COMPONENT_PRE_TEST_ACTION +=	/usr/bin/Xvfb :1 -screen 0 1280x1024x24 >/dev/null 2>&1 &
COMPONENT_TEST_ENV +=		DISPLAY=:1
COMPONENT_POST_TEST_ACTION +=	/usr/bin/pkill -x Xvfb ;

# The tests run with "meson test", not with the default "ninja test": only
# "meson test" can pass arguments to the test programs (--test-args), and
# /colord/window has to be skipped.  It asks the colord daemon on the system
# bus for the device of the monitor the window is on.  Such devices are
# registered by gnome-settings-daemon in a desktop session, so a build host
# has none.
COMPONENT_TEST_CMD=	$(MESON) test
COMPONENT_TEST_ARGS=	--no-rebuild --print-errorlogs --test-args='-s /colord/window'
COMPONENT_TEST_TARGETS=

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# man/meson.build needs the namespaced DocBook XSL stylesheets (xsl-ns),
# which OpenIndiana does not have
CONFIGURE_OPTIONS +=	-Dman=false

# Auto-generated dependencies
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += service/image/colord
REQUIRED_PACKAGES += system/library
