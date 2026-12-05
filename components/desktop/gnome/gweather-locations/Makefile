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

COMPONENT_NAME=		gweather-locations
HUMAN_VERSION=		2026.2
COMPONENT_REVISION=	1
COMPONENT_SUMMARY=	Locations database for libgweather
COMPONENT_ARCHIVE_HASH=	\
	sha256:e7570a3661e0a752a06387b2032585cf588fc56770b1f9f39f1a55d17b2835fe
COMPONENT_FMRI=		library/desktop/gweather-locations
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Libraries
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# Locations.bin is generated at build time by
# build-aux/gen_locations_variant.py, which builds the GVariant with GLib
# from gi (PyGObject); meson runs it with its own Python (PYTHON_VERSION)
REQUIRED_PACKAGES.python +=	library/python/pygobject

# the xmllint test of Locations.xml
TEST_REQUIRED_PACKAGES +=	library/libxml2
# Auto-generated dependencies
