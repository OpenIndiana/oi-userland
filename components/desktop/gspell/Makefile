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
# Copyright 2024 Marcel Telka
#

BUILD_STYLE = meson
USE_DEFAULT_TEST_TRANSFORMS = yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=			gspell
HUMAN_VERSION=			1.14.6
COMPONENT_SUMMARY=		Flexible API to add spell-checking to a GTK application
COMPONENT_ARCHIVE_HASH=		sha256:d02a6f1ff3cf324798f184062a6777302ef4b325deab277d8469d3816c69282d
COMPONENT_FMRI=			library/desktop/gspell-3
COMPONENT_CLASSIFICATION=	Applications/Accessories
COMPONENT_LICENSE=		LGPL-2.1-or-later
COMPONENT_LICENSE_FILE=		LICENSES/LGPL-2.1-or-later.txt

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is needed
PATH = $(PATH.gnu)

# We do not need installed tests (yet)
CONFIGURE_OPTIONS += -Dinstall_tests=false

# Testing needs an X server.  Use display :99 rather than :0 or :1 because
# those might already be served by an ordinary X server.
TEST_X_DISPLAY = :99
TEST_REQUIRED_PACKAGES += x11/server/xvfb
COMPONENT_PRE_TEST_ACTION += /usr/bin/Xvfb $(TEST_X_DISPLAY) >/dev/null 2>&1 &
COMPONENT_TEST_ENV += DISPLAY=$(TEST_X_DISPLAY)
COMPONENT_POST_TEST_ACTION += /usr/bin/pkill -x Xvfb ;

# Auto-generated dependencies
REQUIRED_PACKAGES += $(ICU_LIBRARY_PKG)
REQUIRED_PACKAGES += developer/icu
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/spell-checking/enchant
REQUIRED_PACKAGES += system/library
