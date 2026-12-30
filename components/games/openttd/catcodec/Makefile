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

BUILD_STYLE=		cmake
include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		catcodec
COMPONENT_VERSION=	1.1
COMPONENT_PROJECT_URL=	https://github.com/OpenTTD/catcodec
COMPONENT_FMRI=		games/openttd/catcodec
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC)-source.tar.xz
COMPONENT_ARCHIVE_HASH=	\
	sha256:24f0a634bcabf5f6fc88877b6abbb79686d86dfed0b2f1fb3955d2750d4a5fa6
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/releases/download/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_LICENSE=	GPL-2.0-only
COMPONENT_LICENSE_FILE=	COPYING
COMPONENT_SUMMARY=	Tool to decode and encode the OpenTTD sound sample catalogue
COMPONENT_CLASSIFICATION=	Applications/Games

# Upstream has no test suite.
TEST_TARGET=	$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# Without a build type the build has no optimisation and keeps the asserts.
CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release

# Upstream installs catcodec.1 straight into CMAKE_INSTALL_MANDIR:
# https://github.com/OpenTTD/catcodec/issues/16
CMAKE_MANDIR =	$(CMAKE_DATAROOTDIR)/man/man1

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += system/library
