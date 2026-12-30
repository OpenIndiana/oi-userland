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

COMPONENT_NAME=		gnome-system-monitor
HUMAN_VERSION=		49.1
COMPONENT_SUMMARY=	GNOME System Monitor - process viewer and system monitor
COMPONENT_PROJECT_URL=	https://apps.gnome.org/SystemMonitor/
COMPONENT_ARCHIVE_HASH=	\
	sha256:915b6a321ada12eba7bf578c20c9fe5e41f55d532847cbd124bbddaaec11d70f
COMPONENT_FMRI=		desktop/system-monitor/gnome-system-monitor
COMPONENT_CLASSIFICATION=	Applications/System Utilities
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# The open files list resolves addresses with getnameinfo(3SOCKET), which
# needs -lsocket -lnsl on illumos.
LDFLAGS +=		-lsocket -lnsl

CONFIGURE_OPTIONS +=	-Dsystemd=false

# The tests run with "meson test", not with the default "ninja test": only
# "meson test" can leave out a suite (--no-suite), and the "formatting" suite
# has to be left out.  It runs upstream's check-style.py (uncrustify) over the
# sources: it checks the coding style, not the program, and its result
# depends on the uncrustify version installed.
COMPONENT_TEST_CMD=	$(MESON) test
COMPONENT_TEST_ARGS=	--no-rebuild --print-errorlogs --no-suite formatting
COMPONENT_TEST_TARGETS=

# The unit tests are built with Catch2.
REQUIRED_PACKAGES +=	developer/catch2
# meson adds the validate_metainfo test only if appstreamcli (appstream) is
# found at configure time, and the validate_desktop test only if
# desktop-file-validate (desktop-file-utils) is.
REQUIRED_PACKAGES +=	desktop/appstream
REQUIRED_PACKAGES +=	library/desktop/desktop-file-utils

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += image/library/librsvg
REQUIRED_PACKAGES += library/c++/glibmm-268
REQUIRED_PACKAGES += library/c++/sigcpp3
REQUIRED_PACKAGES += library/desktop/c++/gtkmm-40
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/graphene
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/desktop/libadwaita
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/libgtop
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
