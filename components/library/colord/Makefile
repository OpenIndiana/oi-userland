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

COMPONENT_NAME=		colord
COMPONENT_VERSION=	1.4.8
COMPONENT_PROJECT_URL=	https://www.freedesktop.org/software/colord/
COMPONENT_SUMMARY=	colord - color management daemon and library
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH=	\
	sha256:21500bd68975312a7f0f3ce6019d9f75f42aacaa75ca7115ec720b5445406896
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)releases/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		service/image/colord
COMPONENT_CLASSIFICATION=	System/Hardware
COMPONENT_LICENSE=	GPL-2.0-or-later AND LGPL-2.1-or-later

USE_DEFAULT_TEST_TRANSFORMS=	yes

include $(WS_MAKE_RULES)/common.mk

# helper target
# The libraries (lib/colord) are LGPL-2.1-or-later, the daemon, the tools
# and libcolorhug GPL-2.0-or-later.  The tarball has only the GPL text, so
# the LGPL notice is taken from a library source file.
update-license-file: patch
	( \
		printf -- '--- COPYING ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING ; \
		printf '\n\n--- lib/colord/cd-client.c ------------------------------------------------\n\n' ; \
		$(GSED) -n -e '3,19{s/^ \*//;s/^ //;p}' $(SOURCE_DIR)/lib/colord/cd-client.c \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# colord-test-daemon is left out: it does not test the build, it talks to
# whatever colord runs on the build host's system bus and needs polkit
# authorization for the calling user.  /colord/edid looks up vendor names
# in pnp.ids, which OpenIndiana does not have (see -Dpnp_ids below);
# upstream says the test cannot work without it
# (https://github.com/hughsie/colord/issues/139).
COMPONENT_TEST_CMD=	$(MESON) test
COMPONENT_TEST_ARGS=	--no-rebuild --print-errorlogs
COMPONENT_TEST_ARGS+=	--test-args=-s=/colord/edid
COMPONENT_TEST_TARGETS=	colord-test-private cd-self-test
# /colord/icc compares a time from mktime() with the same time from GLib.
# With TZ unset, illumos' libc takes the zone from /etc/default/init but
# GLib falls back to UTC, so the two differ by the local offset.
COMPONENT_TEST_ENV+=	TZ=UTC

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# meson.build defines _XOPEN_SOURCE=700, which on illumos hides
# TIOCGWINSZ and struct winsize (client/cd-util.c)
CFLAGS +=		-D__EXTENSIONS__

# colord runs as its own user; ids reserved in doc/reserved_uids_and_gids.md
CONFIGURE_OPTIONS +=	-Ddaemon_user=colord
# illumos uses SMF (files/colord.xml), not systemd units or udev rules
CONFIGURE_OPTIONS +=	-Dsystemd=false
CONFIGURE_OPTIONS +=	-Dudev_rules=false
# the ArgyllCMS sensor runs ArgyllCMS' spotread, which OpenIndiana lacks
CONFIGURE_OPTIONS +=	-Dargyllcms_sensor=false
# man/meson.build needs the namespaced DocBook XSL stylesheets (xsl-ns),
# which OpenIndiana does not have
CONFIGURE_OPTIONS +=	-Dman=false
# Without udev's hwdb, colord looks up monitor vendor names in pnp.ids.
# Its place is next to pci.ids and usb.ids from system/data/hardware-registry
# (illumos cmd/hwdata), which does not ship it yet; until then colord
# reports no vendor name for monitors, which it handles.
CONFIGURE_OPTIONS +=	-Dpnp_ids=/usr/share/hwdata/pnp.ids

COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -D -m 0444 $(COMPONENT_DIR)/files/colord.xml \
	    $(PROTOLIBDIR)/svc/manifest/system/colord.xml ;

# Auto-generated dependencies
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += database/sqlite-3
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/lcms2
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/dbus
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += system/library/polkit
