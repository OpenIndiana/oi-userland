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
# Copyright 2026 isoriano1968
#

BUILD_STYLE= cmake
USE_PARALLEL_BUILD = yes
USE_DEFAULT_TEST_TRANSFORMS = yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		Catch2
COMPONENT_VERSION=	3.16.1
COMPONENT_SUMMARY=	Catch2 - unit testing framework for C++
COMPONENT_PROJECT_URL=	https://github.com/catchorg/Catch2
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:d16bd1b8b2364918bd472cb216394acb93bde6784890df0d91bccfb3f28d777d
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_FMRI=		developer/catch2
COMPONENT_CLASSIFICATION=	Development/C++
COMPONENT_LICENSE=	BSL-1.0
COMPONENT_LICENSE_FILE=	LICENSE.txt

include $(WS_MAKE_RULES)/common.mk

CMAKE_OPTIONS +=	-DCMAKE_BUILD_TYPE=Release
# the SelfTest suite is built only in a development build; without -Werror
CMAKE_OPTIONS +=	-DCATCH_DEVELOPMENT_BUILD=ON
CMAKE_OPTIONS +=	-DCATCH_ENABLE_WERROR=OFF
CMAKE_OPTIONS +=	-DCATCH_INSTALL_DOCS=OFF
CMAKE_OPTIONS +=	-DBUILD_SHARED_LIBS=ON

# ctest ends with the run time of each test label
COMPONENT_TEST_TRANSFORMS +=	"-e '/^Label Time Summary:/,\$$d'"

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
