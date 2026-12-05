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

COMPONENT_NAME=		gnome-control-center
HUMAN_VERSION=		45.5
COMPONENT_SUMMARY=	GNOME Settings
COMPONENT_PROJECT_URL=	https://apps.gnome.org/Settings/
COMPONENT_ARCHIVE_HASH=	\
	sha256:3feda47abd21933ad99eec7b384cc9b51756c29cfc6e3fd2b86d14d607872d07
COMPONENT_FMRI=		gnome/preferences/control-center
COMPONENT_CLASSIFICATION=	Applications/Configuration and Preferences
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# mutter is built without Wayland
CONFIGURE_OPTIONS +=	-Dwayland=false

# test-keyboard starts Xvfb with python-dbusmock and sets layouts with setxkbmap
TEST_REQUIRED_PACKAGES +=	library/python/python-dbusmock
TEST_REQUIRED_PACKAGES +=	x11/keyboard/setxkbmap
TEST_REQUIRED_PACKAGES +=	x11/server/xvfb
# Auto-generated dependencies
REQUIRED_PACKAGES += library/audio/pulseaudio
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/colord-gtk
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/gnome-desktop
REQUIRED_PACKAGES += library/desktop/gsound
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/desktop/libadwaita
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/libgtop
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += service/image/colord
REQUIRED_PACKAGES += system/input-method/ibus
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/accountsservice
REQUIRED_PACKAGES += system/library/fontconfig
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += system/library/polkit
REQUIRED_PACKAGES += system/upower
REQUIRED_PACKAGES += x11/library/libepoxy
REQUIRED_PACKAGES += x11/library/libx11
REQUIRED_PACKAGES += x11/library/libxi
