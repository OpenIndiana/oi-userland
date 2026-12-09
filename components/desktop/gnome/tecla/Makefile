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

COMPONENT_NAME=		tecla
HUMAN_VERSION=		51.0
COMPONENT_SUMMARY=	Tecla - keyboard layout viewer
COMPONENT_PROJECT_URL=	https://gitlab.gnome.org/GNOME/tecla
COMPONENT_ARCHIVE_HASH=	\
	sha256:ddf1a8555044171d0d84b580d6d541c3c621ae77996f6bc5edde598de2f8625b
COMPONENT_FMRI=		desktop/keyboard/tecla
COMPONENT_CLASSIFICATION=	Applications/Accessories
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	LICENSE

# tecla has no tests
TEST_TARGET=		$(NO_TESTS)

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# Auto-generated dependencies
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/desktop/libadwaita
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += x11/library/libxkbcommon
