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
# Copyright 2026 Marcel Telka
#

BUILD_STYLE = meson

include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=			xpm-pixbuf
HUMAN_VERSION=			1.0.0
GIT_COMMIT_ID=			d290a0c846687b22d2a8c5aaec83a6689f30e1c3
COMPONENT_SUMMARY=		XPM Pixbuf - Generate GdkPixbufs for XPM data
COMPONENT_SRC=			$(COMPONENT_NAME)-$(GIT_COMMIT_ID)
COMPONENT_ARCHIVE=		$(COMPONENT_SRC).tar.bz2
COMPONENT_ARCHIVE_URL=		https://gitlab.gnome.org/ZanderBrown/$(COMPONENT_NAME)/-/archive/$(GIT_COMMIT_ID)/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH=		sha256:b66c0072d5a037c9fad705d69df515a4ab1afbd16847a70d760b5d2340215f6c
COMPONENT_FMRI=			library/desktop/xpm-pixbuf
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Libraries
COMPONENT_LICENSE=		LGPL-2.1-or-later
COMPONENT_LICENSE_FILE=		COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += system/library
