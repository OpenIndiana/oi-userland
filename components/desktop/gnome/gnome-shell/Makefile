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

include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		gnome-shell
# GNOME 45: the shell runs in a gnome-session 45 session, the last
# gnome-session that works without systemd.  45.10 is the last 45 release.
HUMAN_VERSION=		45.10
COMPONENT_SUMMARY=	GNOME Shell - the GNOME desktop user interface
COMPONENT_ARCHIVE_HASH=	\
	sha256:220ded421aadcb680021fef2d641cbb263c298172a017ec7609d9767b1fd3f66
COMPONENT_FMRI=		gnome/gnome-shell
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Window Managers
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

# The tests (tests/meson.build, the unit tests too) need mutter's test
# library libmutter-test-13, which mutter only builds with its Wayland
# test backend; mutter is built for X11 only.
TEST_TARGET=		$(NO_TESTS)

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# ConsoleKit's D-Bus interfaces for patches/01-consolekit.patch
COMPONENT_POST_UNPACK_ACTION += $(CP) $(COMPONENT_DIR)/files/*.xml $(SOURCE_DIR)/data/dbus-interfaces ;

# No NetworkManager (the captive portal helper is built with it), systemd
# or PipeWire (camera monitor) on OpenIndiana
CONFIGURE_OPTIONS +=	-Dnetworkmanager=false
CONFIGURE_OPTIONS +=	-Dsystemd=false
CONFIGURE_OPTIONS +=	-Dcamera_monitor=false
# see TEST_TARGET
CONFIGURE_OPTIONS +=	-Dtests=false

PYTHON_SCRIPTS +=	usr/bin/gnome-shell-extension-tool
PYTHON_SCRIPTS +=	usr/bin/gnome-shell-test-tool

# g-ir-scanner links its introspection dump program with LDFLAGS, and the
# dump program loads libmozjs (ADDR32); make-rules has no COMPONENT_BUILD_ENV.$(MACH)
ifeq ($(MACH),sparc)
COMPONENT_BUILD_ENV +=	LDFLAGS="$(LDFLAGS) -Wl,-M,$(SOURCE_DIR)/src/sparc-addr32.mapfile"
endif

# the stylesheets
REQUIRED_PACKAGES += developer/sassc

# Auto-generated dependencies
REQUIRED_PACKAGES += gnome/accessibility/at-spi2-core
REQUIRED_PACKAGES += gnome/window-manager/mutter
REQUIRED_PACKAGES += library/audio/pulseaudio
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/gjs
REQUIRED_PACKAGES += library/desktop/gnome-desktop
REQUIRED_PACKAGES += library/desktop/graphene
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/desktop/json-glib
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/gnome/evolution-data-server
REQUIRED_PACKAGES += library/gnome/gcr-4
REQUIRED_PACKAGES += library/gnome/gnome-autoar
REQUIRED_PACKAGES += library/libical
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += system/library/polkit
REQUIRED_PACKAGES += x11/library/libx11
REQUIRED_PACKAGES += x11/library/libxfixes
REQUIRED_PACKAGES.python += library/python/pygobject
REQUIRED_PACKAGES.python += library/python/simplejson
REQUIRED_PACKAGES.python += runtime/python
