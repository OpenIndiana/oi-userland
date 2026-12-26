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
# Copyright 2022 erwinlem
#

BUILD_STYLE= cmake
USE_PARALLEL_BUILD= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		domoticz
COMPONENT_VERSION=	2026.4
COMPONENT_SUMMARY=	Open source Home Automation System
COMPONENT_PROJECT_URL=	https://www.domoticz.com/
COMPONENT_FMRI=		network/${COMPONENT_NAME}
COMPONENT_CLASSIFICATION=Applications/Internet
COMPONENT_SRC=          $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL=	https://github.com/domoticz/domoticz/archive/refs/tags/$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:9cc0deff15cc1466d1c006295f0af253681ff844a2d70d8fad511082a9cce66e
COMPONENT_LICENSE=	GPL-3.0 license
COMPONENT_LICENSE_FILE=	License.txt
COMPONENT_ANITYA_ID=	21342

TEST_TARGET= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

CMAKE_PREFIX = /usr/${COMPONENT_NAME}

# GitHub tag archives do not contain the git submodules; the build needs
# minizip, libwebem, jwt-cpp and jsoncpp.  Clone them at the commits pinned
# by the 2026.4 tag so the build stays reproducible.
COMPONENT_PRE_CMAKE_ACTION += ([ -d $(SOURCE_DIR)/extern/minizip/.git ] || (git clone -q https://github.com/domoticz/minizip.git $(SOURCE_DIR)/extern/minizip && git -C $(SOURCE_DIR)/extern/minizip checkout -q aee7fbddf118d9363575af96310c29fa747d70c0)) ;
COMPONENT_PRE_CMAKE_ACTION += ([ -d $(SOURCE_DIR)/extern/libwebem/.git ] || (git clone -q https://github.com/domoticz/libwebem.git $(SOURCE_DIR)/extern/libwebem && git -C $(SOURCE_DIR)/extern/libwebem checkout -q dde28f230efefa279aceb92f039ea251b34234d8)) ;
COMPONENT_PRE_CMAKE_ACTION += ([ -d $(SOURCE_DIR)/extern/jwtcpp/.git ] || (git clone -q https://github.com/Thalhammer/jwt-cpp.git $(SOURCE_DIR)/extern/jwtcpp && git -C $(SOURCE_DIR)/extern/jwtcpp checkout -q 3e037df3e669633a3044618e30550ea2f212e915)) ;
COMPONENT_PRE_CMAKE_ACTION += ([ -d $(SOURCE_DIR)/extern/jsoncpp/.git ] || (git clone -q https://github.com/open-source-parsers/jsoncpp.git $(SOURCE_DIR)/extern/jsoncpp && git -C $(SOURCE_DIR)/extern/jsoncpp checkout -q 89e2973c754a9c02a49974d839779b151e95afd6)) ;

CXXFLAGS += -pthreads
# Domoticz only adds the Python include directories, it never links
# libpython, so the link fails on Py_IncRef; pin the interpreter to
# the gate default so headers and library match.
LDFLAGS += -lnsl -lsocket -lsqlite3 -lpython$(PYTHON_VERSION)
CMAKE_OPTIONS += -DPython3_EXECUTABLE=$(PYTHON)

# The system jsoncpp cmake config predates CMake 3.5 policies and its static
# target references a libjsoncpp.a the package does not ship, so use the
# bundled jsoncpp submodule instead.
CMAKE_OPTIONS += -DCMAKE_POLICY_VERSION_MINIMUM=3.5
CMAKE_OPTIONS += -DUSE_BUILTIN_JSONCPP=ON
CMAKE_OPTIONS += -DUSE_BUILTIN_MQTT=OFF
CMAKE_OPTIONS += -DUSE_BUILTIN_SQLITE=OFF

# Build dependencies
REQUIRED_PACKAGES+= library/cereal

# Auto-generated dependencies
REQUIRED_PACKAGES += $(OPENSSL_PKG)
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += database/sqlite-3
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += network/mosquitto
REQUIRED_PACKAGES += runtime/lua-54
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += system/library/usb/libusb
REQUIRED_PACKAGES += web/curl
REQUIRED_PACKAGES.python += runtime/python
