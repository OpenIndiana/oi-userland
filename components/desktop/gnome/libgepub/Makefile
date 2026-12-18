#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL)". You may only
# use this file in accordance with the terms of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source.  A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2026 Andreas Wacknitz
#

BUILD_STYLE= meson
include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		libgepub
COMPONENT_VERSION=	0.7.3
COMPONENT_SUMMARY=	Library to read and embed epub documents
COMPONENT_ARCHIVE_HASH=	sha256:5a56695aa8a9132d67c0792a40f252ce0a48d9d032b4e1a8a6ce98af14fd5e1b
COMPONENT_FMRI=		library/gnome/gepub
COMPONENT_CLASSIFICATION= Desktop (GNOME)/Libraries
COMPONENT_LICENSE=	LGPLv2.1+
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES += library/desktop/webkitgtk2
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/libarchive
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += system/library
