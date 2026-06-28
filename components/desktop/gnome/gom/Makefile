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
# Copyright 2025 Marcel Telka
#

BUILD_STYLE = meson
USE_DEFAULT_TEST_TRANSFORMS = yes

include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=			gom
HUMAN_VERSION=			0.5.6
COMPONENT_SUMMARY=		GObject Data Mapper
COMPONENT_ARCHIVE_HASH=		sha256:4d7a5e268698c8e7e40603e36e9e3a2b76133931ce1b637c1136301491b54cc3
COMPONENT_FMRI=			library/gnome/libgom
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Libraries
COMPONENT_LICENSE=		LGPL-2.1-only
COMPONENT_LICENSE_FILE=		COPYING
COMPONENT_ANITYA_ID=	13230

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

CONFIGURE_OPTIONS += -Dpygobject-override-dir=$(PYTHON_VENDOR_PACKAGES)/gi/overrides

# Auto-generated dependencies
REQUIRED_PACKAGES += database/sqlite-3
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += system/library
