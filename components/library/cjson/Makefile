#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"). You may
# only use this file in accordance with the terms of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source. A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2026 Andreas Wacknitz
#

BUILD_STYLE= cmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		cJSON
COMPONENT_VERSION=	1.7.19
COMPONENT_SUMMARY=	Lightweight, portable, general purpose C library for parsing JSON
COMPONENT_PROJECT_URL=	https://github.com/DaveGamble/cJSON
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:7fa616e3046edfa7a28a32d5f9eacfd23f92900fe1f8ccd988c1662f30454562
COMPONENT_FMRI=		library/cjson
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_LICENSE=	MIT
COMPONENT_LICENSE_FILE=	LICENSE

USE_DEFAULT_TEST_TRANSFORMS= yes
include $(WS_MAKE_RULES)/common.mk

DROP_STATIC_LIBRARIES=	yes

CMAKE_OPTIONS += -DCMAKE_POLICY_VERSION_MINIMUM=3.5

CMAKE_OPTIONS += -DBUILD_SHARED_LIBS=ON
CMAKE_OPTIONS += -DENABLE_CJSON_VERSION_SO=ON
# cJSON_Utils is not needed by any consumer in this gate.
CMAKE_OPTIONS += -DENABLE_CJSON_UTILS=OFF
# The upstream test suite is a single self contained program (test.c linked
# against the library); the valgrind wrapper is opt in and stays off.
CMAKE_OPTIONS += -DENABLE_CJSON_TEST=ON

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
