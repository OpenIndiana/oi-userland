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

BUILD_STYLE=		cmake
USE_DEFAULT_TEST_TRANSFORMS=	yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		lzfse
COMPONENT_VERSION=	1.0
COMPONENT_SUMMARY=	LZFSE compression library and command line tool (Apple)
COMPONENT_PROJECT_URL=	https://github.com/lzfse/lzfse
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_NAME)-$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/refs/tags/$(COMPONENT_NAME)-$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:cf85f373f09e9177c0b21dbfbb427efaedc02d035d2aade65eb58a3cbf9ad267
COMPONENT_FMRI=		library/lzfse
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_LICENSE=	BSD-3-Clause
COMPONENT_LICENSE_FILE=	LICENSE

include $(WS_MAKE_RULES)/common.mk

CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release
# lzfse 1.0 asks for cmake 2.8.6; CMake 4 needs an explicit policy floor
CMAKE_OPTIONS += -DCMAKE_POLICY_VERSION_MINIMUM=3.5

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
