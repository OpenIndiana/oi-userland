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

COMPONENT_NAME=		libgweather
HUMAN_VERSION=		4.6.0
COMPONENT_SUMMARY=	libgweather - GNOME weather and location library
COMPONENT_ARCHIVE_HASH=	\
	sha256:7f5d0e8c9685ef2ff46c2f3a57cae48d7bf3540b2d83921f889ef28e6a876788
COMPONENT_FMRI=		library/desktop/libgweather
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Libraries
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

CONFIGURE_OPTIONS +=	-Denable_vala=true
CONFIGURE_OPTIONS +=	-Dzoneinfo_dir=$(USRSHARELIBDIR)/zoneinfo

# Manually added build dependencies
REQUIRED_PACKAGES +=	developer/vala
REQUIRED_PACKAGES.python += library/python/gi-docgen
# the locations database (Locations.bin), found with pkg-config and read at run time
REQUIRED_PACKAGES +=	library/desktop/gweather-locations

# Auto-generated dependencies
REQUIRED_PACKAGES += library/desktop/geocode-glib
REQUIRED_PACKAGES += library/desktop/json-glib
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/libsoup3
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
