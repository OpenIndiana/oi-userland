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

# 49.x is the newest release that builds with OpenIndiana's GTK 4 (4.18);
# nautilus 50 needs gtk4 >= 4.20 and glycin
COMPONENT_NAME=		nautilus
HUMAN_VERSION=		49.6
COMPONENT_SUMMARY=	Files (Nautilus) - GNOME file manager
COMPONENT_PROJECT_URL=	https://apps.gnome.org/Nautilus/
COMPONENT_ARCHIVE_HASH=	\
	sha256:b68ab4185faa35e80d22825477d681a563a7606622eed24018b1bcbee83b26cc
COMPONENT_FMRI=		gnome/file-manager/nautilus
COMPONENT_CLASSIFICATION=	Applications/System Utilities
COMPONENT_LICENSE=	GPL-3.0-or-later
COMPONENT_LICENSE_FILE=	LICENSE

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# Upstream builds with -std=c11 -D_GNU_SOURCE; on illumos the strict C11 mode
# hides newlocale() and locale_t unless __EXTENSIONS__ is defined
CFLAGS +=		-D__EXTENSIONS__

# PackageKit and libcloudproviders are not available on OpenIndiana
CONFIGURE_OPTIONS +=	-Dpackagekit=false
CONFIGURE_OPTIONS +=	-Dcloudproviders=false

# Upstream installs these localsearch files for running Nautilus in a Flatpak
# sandbox (the D-Bus services start /app/libexec/localsearch-3); they are of
# no use on OpenIndiana
COMPONENT_POST_INSTALL_ACTION += \
	$(RM) $(PROTO_DIR)$(USRSHAREDIR)/dbus-1/services/org.gnome.Nautilus.Tracker3.* ; \
	$(RM) -r $(PROTO_DIR)$(USRSHAREDIR)/localsearch3 ;

# Nautilus reads the localsearch (Tracker 3 miner) settings schema at start,
# and meson looks for the localsearch program when it configures the tests
REQUIRED_PACKAGES +=	library/desktop/search/localsearch

# gnome-desktop-4.pc requires gsettings-desktop-schemas.pc and
# xkeyboard-config.pc, which the gnome-desktop package does not pull in
REQUIRED_PACKAGES +=	gnome/config/gsettings-desktop-schemas
REQUIRED_PACKAGES +=	x11/keyboard/data-xkb

# meson adds the validate-desktop and validate-appdata tests only if these
# are installed at configure time
REQUIRED_PACKAGES +=	desktop/appstream
REQUIRED_PACKAGES +=	library/desktop/desktop-file-utils

# test-thumbnails is in the displayless suite but calls gtk_test_init(), which
# needs an X server, before it skips itself for want of bwrap
TEST_REQUIRED_PACKAGES += x11/server/xvfb
COMPONENT_PRE_TEST_ACTION += /usr/bin/Xvfb :0 >/dev/null 2>&1 &
COMPONENT_TEST_ENV += DISPLAY=:0
COMPONENT_POST_TEST_ACTION += /usr/bin/pkill -x Xvfb ;

# Auto-generated dependencies
REQUIRED_PACKAGES += $(ICU_LIBRARY_PKG)
REQUIRED_PACKAGES += developer/icu
REQUIRED_PACKAGES += image/library/gexiv2
REQUIRED_PACKAGES += library/audio/gstreamer
REQUIRED_PACKAGES += library/audio/gstreamer/plugin/base
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/gnome-desktop
REQUIRED_PACKAGES += library/desktop/graphene
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/desktop/libadwaita
REQUIRED_PACKAGES += library/desktop/libportal
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/gnome/gnome-autoar
REQUIRED_PACKAGES += library/gnome/tinysparql
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += x11/library/libx11
