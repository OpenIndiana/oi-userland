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

USE_PARALLEL_BUILD= yes
USE_DEFAULT_TEST_TRANSFORMS= yes
BUILD_STYLE= cmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         mtxclient
COMPONENT_VERSION=      0.10.1
COMPONENT_SUMMARY=      Client API library for the Matrix protocol
COMPONENT_PROJECT_URL=  https://github.com/Nheko-Reborn/mtxclient
COMPONENT_FMRI=         network/chat/mtxclient
COMPONENT_SRC=          $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH= sha256:203be46a08e1dc6cfc068d0911f3b09976f48e4cc4302c3517b9c0f4e53631e3
COMPONENT_ARCHIVE_URL=	https://github.com/Nheko-Reborn/$(COMPONENT_NAME)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_CLASSIFICATION= Applications/Internet
COMPONENT_LICENSE=      MIT
COMPONENT_LICENSE_FILE= LICENSE
COMPONENT_ANITYA_ID=  18303

include $(WS_MAKE_RULES)/common.mk

CXXFLAGS += -fpermissive

CMAKE_OPTIONS += -DBUILD_LIB_TESTS=ON
CMAKE_OPTIONS += -DBUILD_LIB_EXAMPLES=OFF

# The test programs connection, client_api, media_api, e2ee, device and
# pushrules talk to a Matrix homeserver on localhost:8008, which is not
# availableD during a build.
COMPONENT_TEST_ARGS += -E "BasicConnectivity|ClientAPI|MediaAPI|Encryption|Devices|Pushrules"

# Manually added build dependencies
REQUIRED_PACKAGES += library/c++/nlohmann-json
REQUIRED_PACKAGES += developer/googletest

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += $(OPENSSL_PKG)
REQUIRED_PACKAGES += library/c++/spdlog
REQUIRED_PACKAGES += library/c++/spdlog-117
REQUIRED_PACKAGES += library/olm
REQUIRED_PACKAGES += library/re2
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += web/coeurl
