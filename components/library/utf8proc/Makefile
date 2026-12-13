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
# Copyright 2026 Andreas Wacknitz
#

BUILD_STYLE= cmake
USE_DEFAULT_TEST_TRANSFORMS= yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		utf8proc
COMPONENT_VERSION=	2.12.0
COMPONENT_REVISION=	1
COMPONENT_SUMMARY=	Utility for Unicode processings, mainly UTF-8
COMPONENT_PROJECT_URL=	https://github.com/JuliaStrings/utf8proc
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_NAME)-$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:f564011d38b2888d583d510b08e69ffa15aa117155db1b9b49ef1dfe1fa25111
COMPONENT_FMRI=		library/$(COMPONENT_NAME)
COMPONENT_CLASSIFICATION= System/Libraries
COMPONENT_LICENSE=	MIT
COMPONENT_LICENSE_FILE=	LICENSE.md

include $(WS_MAKE_RULES)/common.mk

CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release
CMAKE_OPTIONS += -DUTF8PROC_ENABLE_TESTING=ON
CMAKE_OPTIONS += -DBUILD_SHARED_LIBS=ON

# Manually added test dependencies
TEST_REQUIRED_PACKAGES += data/unicode-ucd

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
