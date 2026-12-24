#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"). You may
# only use this file in accordance with the terms of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source.  A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2026 Andreas Wacknitz
#

BUILD_STYLE= cmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         kdsingleapplication-qt6
COMPONENT_VERSION=      1.2.1
COMPONENT_SUMMARY=      Detect and communicate with a second instance of an application (Qt6)
COMPONENT_PROJECT_URL=  https://github.com/KDAB/KDSingleApplication
COMPONENT_SRC=          KDSingleApplication-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH= sha256:e3254ce9dc5ecf6d61ef83264bc61d486a307f0e3c9ed1bb2176f068cdbcbe09
COMPONENT_ARCHIVE_URL=  https://github.com/KDAB/KDSingleApplication/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_FMRI=         library/qt6/kdsingleapplication
COMPONENT_CLASSIFICATION= Desktop (GNOME)/Libraries
COMPONENT_LICENSE=      MIT
COMPONENT_LICENSE_FILE= LICENSE.txt
COMPONENT_ANITYA_ID=    370439

TEST_TARGET= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

CMAKE_OPTIONS += -D KDSingleApplication_QT6=ON
CMAKE_OPTIONS += -DCMAKE_PREFIX_PATH=$(QT6_LIBDIR)/cmake
CMAKE_OPTIONS += -D QT_DIR=$(QT6_LIBDIR)/cmake/Qt6
CMAKE_OPTIONS += -D KDSingleApplication_EXAMPLES=OFF
CMAKE_OPTIONS += -D QT_FIND_PRIVATE_MODULES=ON

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += library/qt6
REQUIRED_PACKAGES += system/library
