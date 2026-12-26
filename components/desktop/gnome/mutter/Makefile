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

COMPONENT_NAME=		mutter
# GNOME Shell builds only against the libmutter API of the same mutter
# release (libmutter-13 for 45).  GNOME Shell stays at 45 with gnome-session
# 45, which still builds without systemd (46 and later require it); its
# ConsoleKit port comes from solaris-userland, which ships GNOME Shell 45 and
# mutter 45.7 too.  45.7 is the last mutter 45 release.
HUMAN_VERSION=		45.7
COMPONENT_SUMMARY=	mutter - GNOME window manager and compositor
COMPONENT_ARCHIVE_HASH=	\
	sha256:5fa01a100c468efa1ddc232cb3c91865d092760946e3e3c61b2b6cd31f000968
COMPONENT_FMRI=		gnome/window-manager/mutter
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Window Managers
COMPONENT_LICENSE=	GPL-2.0-or-later AND LGPL-2.0-or-later AND MIT

# All test suites, the Cogl and Clutter ones too, are in src/tests, which
# meson builds only with the core tests, and those need Wayland ("Tests
# require Wayland to be enabled"); this build is X11 only.  meson also wants
# xvfb-run for any test, which OpenIndiana does not have.
TEST_TARGET=		$(NO_TESTS)

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# helper target
# mutter is GPL-2.0-or-later; its private copies of Clutter (libmutter-clutter)
# and Cogl (libmutter-cogl) are LGPL-2.0-or-later and MIT.  The tarball has
# only the GPL text, so the other notices are taken from source files.
update-license-file: patch
	( \
		printf -- '--- COPYING ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING ; \
		printf '\n\n--- clutter/clutter/clutter-actor.c ---------------------------------------\n\n' ; \
		$(GSED) -n -e '8,22{s/^ \*//;s/^ //;p}' $(SOURCE_DIR)/clutter/clutter/clutter-actor.c ; \
		printf '\n\n--- cogl/cogl/cogl-context.c ----------------------------------------------\n\n' ; \
		$(GSED) -n -e '6,26{s/^ \*//;s/^ //;p}' $(SOURCE_DIR)/cogl/cogl/cogl-context.c \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# X11 only: no Wayland, no native (KMS) backend.  No systemd, udev,
# libwacom, sysprof (profiler) or PipeWire (remote desktop) on OpenIndiana.
CONFIGURE_OPTIONS +=	-Dnative_backend=false
CONFIGURE_OPTIONS +=	-Dwayland=false
CONFIGURE_OPTIONS +=	-Dxwayland=false
CONFIGURE_OPTIONS +=	-Dsystemd=false
CONFIGURE_OPTIONS +=	-Dudev=false
CONFIGURE_OPTIONS +=	-Dlibwacom=false
CONFIGURE_OPTIONS +=	-Dprofiler=false
CONFIGURE_OPTIONS +=	-Dremote_desktop=false
# see TEST_TARGET
CONFIGURE_OPTIONS +=	-Dtests=false

# Auto-generated dependencies
REQUIRED_PACKAGES += gnome/accessibility/at-spi2-core
REQUIRED_PACKAGES += library/c++/harfbuzz
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/gnome-desktop
REQUIRED_PACKAGES += library/desktop/graphene
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/desktop/json-glib
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/desktop/startup-notification
REQUIRED_PACKAGES += library/desktop/xdg/libcanberra
REQUIRED_PACKAGES += library/fribidi
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/lcms2
REQUIRED_PACKAGES += service/image/colord
REQUIRED_PACKAGES += service/opengl/ogl-select
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/fontconfig
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += x11/library/libice
REQUIRED_PACKAGES += x11/library/libsm
REQUIRED_PACKAGES += x11/library/libx11
REQUIRED_PACKAGES += x11/library/libxcb
REQUIRED_PACKAGES += x11/library/libxcomposite
REQUIRED_PACKAGES += x11/library/libxcursor
REQUIRED_PACKAGES += x11/library/libxdamage
REQUIRED_PACKAGES += x11/library/libxext
REQUIRED_PACKAGES += x11/library/libxfixes
REQUIRED_PACKAGES += x11/library/libxi
REQUIRED_PACKAGES += x11/library/libxinerama
REQUIRED_PACKAGES += x11/library/libxkbcommon
REQUIRED_PACKAGES += x11/library/libxkbfile
REQUIRED_PACKAGES += x11/library/libxrandr
REQUIRED_PACKAGES += x11/library/libxtst
