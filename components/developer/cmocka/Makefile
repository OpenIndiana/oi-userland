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
# Copyright 2022, Daniel Chan
# Copyright 2023, Niklas Poslovski
#

BUILD_STYLE= cmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         cmocka
COMPONENT_VERSION=      2.0.5
COMPONENT_SUMMARY=      Unit testing framework for C with support for mock objects
COMPONENT_PROJECT_URL=  https://cmocka.org/
COMPONENT_SRC=          $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_URL=	https://cmocka.org/files/2.0/$(COMPONENT_ARCHIVE)
COMPONENT_SIG_URL=		$(COMPONENT_ARCHIVE_URL).asc
COMPONENT_ARCHIVE_HASH=	sha256:84303d93cff31654a52deb500b2593dac188abd4420bafa9cf7ed346670368c1
COMPONENT_FMRI=         library/cmocka
COMPONENT_CLASSIFICATION=Development/C
COMPONENT_LICENSE=      Apache 2.0
COMPONENT_LICENSE_FILE= LICENSE
COMPONENT_ANITYA_ID=	11779

include $(WS_MAKE_RULES)/common.mk

CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release
CMAKE_OPTIONS += -DUNIT_TESTING=ON
CMAKE_OPTIONS += -DWITH_EXAMPLES=OFF

# Ignore test and total runtimes and blank lines, which vary between runs.
COMPONENT_TEST_TRANSFORMS += "-e 's/ *[0-9]\{1,\}\.[0-9]\{1,\} sec//'"
COMPONENT_TEST_TRANSFORMS += "-e '/^Total Test time/d'"
COMPONENT_TEST_TRANSFORMS += "-e '/^$$/d'"

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
