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

COMPONENT_NAME=		gnome-settings-daemon
# The settings daemon of the GNOME 45 Shell stack (mutter, gnome-shell and
# gnome-session 45, the last gnome-session that runs without systemd).
# 45.1 is the last 45 release.
HUMAN_VERSION=		45.1
COMPONENT_SUMMARY=	GNOME Settings Daemon
COMPONENT_ARCHIVE_HASH=	\
	sha256:c62bfec9817eee5b83ebe901a9286189a67eb5ff033c5dd41506574f822bf090
COMPONENT_FMRI=		gnome/gnome-settings-daemon
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Sessions
COMPONENT_LICENSE=	GPL-2.0-or-later AND LGPL-2.1-or-later

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# helper target
# The daemon and most plugins are GPL-2.0-or-later; some sources (e.g. the
# media-keys MPRIS controller) are LGPL-2.1-or-later.
update-license-file: patch
	( \
		printf -- '--- COPYING ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING ; \
		printf '\n\n--- COPYING.LIB -----------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING.LIB \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# Linux-only parts (ALSA, udev, rfkill), and what OpenIndiana does not
# have: NetworkManager, ModemManager (wwan), systemd.  X11 only, like mutter.
CONFIGURE_OPTIONS +=	-Dalsa=false
CONFIGURE_OPTIONS +=	-Dgudev=false
CONFIGURE_OPTIONS +=	-Drfkill=false
CONFIGURE_OPTIONS +=	-Dnetwork_manager=false
CONFIGURE_OPTIONS +=	-Dwwan=false
CONFIGURE_OPTIONS +=	-Dsystemd=false
CONFIGURE_OPTIONS +=	-Dwayland=false

# test-power preloads umockdev (Linux-only, not packaged), so all eight
# parts fail at start.  test-xsettings starts a dummy gnome-session and waits
# for its debug line "Done adding required components" on stdout; gnome-session
# logs through syslog(3) and copies that to stderr only with the LOG_PERROR
# option of openlog(), which illumos does not have, so the line never comes
# and the test fails.  gcm-self-test passes.
TEST_REQUIRED_PACKAGES += x11/server/xvfb
TEST_REQUIRED_PACKAGES.python += library/python/pygobject
TEST_REQUIRED_PACKAGES.python += library/python/python-dbusmock

# Auto-generated dependencies
REQUIRED_PACKAGES += library/audio/pulseaudio
REQUIRED_PACKAGES += library/desktop/geoclue
REQUIRED_PACKAGES += library/desktop/geocode-glib
REQUIRED_PACKAGES += library/desktop/gnome-desktop
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/libgweather
REQUIRED_PACKAGES += library/desktop/p11-kit
REQUIRED_PACKAGES += library/desktop/xdg/libcanberra
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/gnome/gcr-4
REQUIRED_PACKAGES += library/libnotify
REQUIRED_PACKAGES += library/print/cups-libs
REQUIRED_PACKAGES += service/image/colord
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/fontconfig
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += system/library/polkit
REQUIRED_PACKAGES += system/upower
REQUIRED_PACKAGES += x11/library/libx11
REQUIRED_PACKAGES += x11/library/libxext
REQUIRED_PACKAGES += x11/library/libxfixes
REQUIRED_PACKAGES += x11/library/libxi
