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
# Copyright (c) 2015, 2023, Oracle and/or its affiliates.
# Copyright 2023 Andreas Wacknitz
#

BUILD_STYLE= cmake
USE_PARALLEL_BUILD= yes
USE_DEFAULT_TEST_TRANSFORMS= yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         libproxy
COMPONENT_VERSION=      0.4.18
COMPONENT_REVISION=		4
COMPONENT_SUMMARY=      Libproxy is a library that provides automatic proxy configuration management
COMPONENT_PROJECT_URL=  https://libproxy.github.io/libproxy/
COMPONENT_SRC=          $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH= sha256:69b5856e9ea42c38ac77e6b8c92ffc86a71d341fef74e77bef85f9cc6c47a4b1
COMPONENT_ARCHIVE_URL=	https://github.com/libproxy/libproxy/releases/download/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=			library/libproxy
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_LICENSE=		LGPL-2.1-only
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/common.mk

CMAKE_OPTIONS += -DWITH_PYTHON3=ON
CMAKE_OPTIONS += -DPYTHON3_EXECUTABLE="$(PYTHON)"
CMAKE_OPTIONS += -DPYTHON3_SITEPKG_DIR="$(PYTHON_VENDOR_PACKAGES)"

CMAKE_OPTIONS += -DCMAKE_POLICY_VERSION_MINIMUM=3.5
CMAKE_OPTIONS += -DINCLUDE_INSTALL_DIR="$(USRINCDIR)/$(COMPONENT_NAME)"
CMAKE_OPTIONS += -DPERL_VENDORINSTALL=ON
CMAKE_OPTIONS += -DPERL_EXECUTABLE=$(PERL)
CMAKE_OPTIONS += -DWITH_PYTHON2=OFF
CMAKE_OPTIONS += -DWITH_KDE=OFF
# Required for other components.
CMAKE_OPTIONS += -DWITH_GNOME3=ON
CMAKE_OPTIONS += -DWITH_VALA=ON
# We do not want any pacrunner for now.
CMAKE_OPTIONS += -DWITH_DUKTAPE=OFF

LDFLAGS += -lsocket -lxnet -lnsl

# Install our own man page
COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -Dt $(PROTOUSRSHAREMANDIR)/man3lib $(COMPONENT_DIR)/files/libproxy.3lib ;

# The Python module is not pre-compiled by meson so we need to do so manually
COMPONENT_POST_INSTALL_ACTION += \
    $(PYTHON) -m compileall -s $(PROTO_DIR) -p / $(PROTOPYTHONVENDORDIR)/libproxy.py ;

# Move the 'proxy' binary to demos
COMPONENT_POST_INSTALL_ACTION += $(INSTALL) -d $(PROTOUSRDIR)/demo/jds/bin/ ;
COMPONENT_POST_INSTALL_ACTION += $(MV) $(PROTOUSRBINDIR)/proxy $(PROTOUSRDIR)/demo/jds/bin/ ;

# Build dependencies
REQUIRED_PACKAGES.python += runtime/python

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += system/library
