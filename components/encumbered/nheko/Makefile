#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL)". You may
# only use this file in accordance with the terms of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source. A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2023 Niklas Poslovski
#

BUILD_STYLE = cmake
USE_PARALLEL_BUILD = yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         nheko
COMPONENT_VERSION=      0.12.1
COMPONENT_SUMMARY=      Desktop client for Matrix using Qt and C++20.
COMPONENT_PROJECT_URL=  https://nheko-reborn.github.io/
COMPONENT_FMRI=         communication/im/nheko
COMPONENT_SRC=          $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH= \
    sha256:81cc613ee2420b1289c9cc7aeee81cae69a153971fd3112225e48d1c7b224ea5
COMPONENT_ARCHIVE_URL=	https://github.com/Nheko-Reborn/$(COMPONENT_NAME)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_CLASSIFICATION=       Applications/Internet
COMPONENT_LICENSE=      GPLv3
COMPONENT_ANITYA_ID=	16950
COMPONENT_LICENSE_FILE= COPYING

TEST_TARGET = $(NO_TESTS)
include $(WS_MAKE_RULES)/encumbered.mk
include $(WS_MAKE_RULES)/common.mk

PATH= $(QT6_BINDIR):$(PATH.gnu)

LDFLAGS += -Wl,-rpath,$(QT6_LIBDIR)
CMAKE_OPTIONS += -DCMAKE_PREFIX_PATH=$(QT6_LIBDIR)/cmake
# nheko can build both helper libraries from its bundled sources, but those are
# not packaged, so take the oi-userland ones instead:
#   library/qt6/qtkeychain          (find_package(Qt6Keychain))
#   library/qt6/kdsingleapplication (find_package(KDSingleApplication-qt6))
# Qt6 only loads the private module packages (Qt6::QmlPrivate, needed by nheko)
# when QT_FIND_PRIVATE_MODULES is set; a distribution install has no
# Qt6Qml-build.cmake and no QT_REPO_MODULE_VERSION, so the target would be missing.
CMAKE_OPTIONS += -D QT_FIND_PRIVATE_MODULES=ON

# Qt 6.10 deprecates QSortFilterProxyModel::invalidateFilter(), which nheko still
# calls, and marks QFile::open() nodiscard
CXXFLAGS += -Wno-error=deprecated-declarations -Wno-error=unused-result

# Manually added build dependencies
REQUIRED_PACKAGES += library/c++/nlohmann-json
REQUIRED_PACKAGES += database/lmdb/library/c++/lmdbxx

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += database/lmdb
REQUIRED_PACKAGES += developer/fmt
REQUIRED_PACKAGES += library/audio/gstreamer
REQUIRED_PACKAGES += library/audio/gstreamer/plugin/bad
REQUIRED_PACKAGES += library/audio/gstreamer/plugin/base
REQUIRED_PACKAGES += library/c++/spdlog
REQUIRED_PACKAGES += library/c++/spdlog-117
REQUIRED_PACKAGES += library/cmark
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/olm
REQUIRED_PACKAGES += library/qt6
REQUIRED_PACKAGES += library/qt6/kdsingleapplication
REQUIRED_PACKAGES += library/qt6/qtkeychain
REQUIRED_PACKAGES += network/chat/mtxclient
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
