#
# CDDL HEADER START
#
# The contents of this file are subject to the terms of the
# Common Development and Distribution License (the "License").
# You may not use this file except in compliance with the License.
#
# You can obtain a copy of the license at usr/src/OPENSOLARIS.LICENSE
# or http://www.opensolaris.org/os/licensing.
# See the License for the specific language governing permissions
# and limitations under the License.
#
# When distributing Covered Code, include this CDDL HEADER in each
# file and include the License file at usr/src/OPENSOLARIS.LICENSE.
# If applicable, add the following below this CDDL HEADER, with the
# fields enclosed by brackets "[]" replaced with your own identifying
# information: Portions Copyright [yyyy] [name of copyright owner]
#
# CDDL HEADER END
#

#
# Copyright (c) 2011, 2013, Oracle and/or its affiliates. All rights reserved.
# Copyright 2026 Andreas Wacknitz
#

BUILD_STYLE= cmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		snort
COMPONENT_VERSION=	3.13.3.0
COMPONENT_SUMMARY=	snort - Network Intrusion and Protection Detector
COMPONENT_PROJECT_URL=	https://www.snort.org/
COMPONENT_SRC=		snort3-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH=	\
    sha256:4fd9c7a7b5c9a705d6026c9819f18d51220ed9b72debb3e1dd6163c805b3c992
COMPONENT_ARCHIVE_URL=	https://github.com/snort3/snort3/archive/refs/tags/$(COMPONENT_VERSION).tar.gz
COMPONENT_FMRI=	diagnostic/snort
COMPONENT_CLASSIFICATION=	Applications/Internet
COMPONENT_LICENSE=	GPLv2, BSD, LGPLv2.1
COMPONENT_ANITYA_ID=	13263

TEST_TARGET= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

PATH= $(PATH.gnu)

# Snort 3 links the DAQ modules dynamically
CMAKE_OPTIONS += -D ENABLE_STATIC_DAQ=OFF

# The gate's developer/luajit delivers libluajit-5.1.a only, no shared object.
CMAKE_OPTIONS += -D STATIC_LUAJIT=ON

# snort's FindPCRE2 asks pkg-config for a module named libpcre2, which our
# library/pcre2 does not provide (it ships libpcre2-8.pc).
CMAKE_OPTIONS += -D PCRE2_INCLUDE_DIR_HINT=$(USRINCDIR)/pcre
CMAKE_OPTIONS += -D PCRE2_LIBRARIES_DIR_HINT=$(USRLIBDIR.$(BITS))

# GNUInstallDirs defaults CMAKE_INSTALL_SYSCONFDIR to a path relative to the
# prefix, which would install the lua configuration below /usr/etc
CMAKE_OPTIONS += -DCMAKE_INSTALL_SYSCONFDIR=$(ETCDIR)

# Resolving the PLT entry of __once_proxy (used by std::call_once) lazily jumps
# to a null address with the default -z ignore/-z lazy combination here, which
# crashes snort as soon as a configuration is loaded.  Bind relocations eagerly.
LD_OPTIONS += -z now

# Manually added build dependencies
REQUIRED_PACKAGES += developer/luajit
REQUIRED_PACKAGES += developer/lexer/flex

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += $(OPENSSL_PKG)
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += compress/xz
REQUIRED_PACKAGES += developer/hwloc
REQUIRED_PACKAGES += library/brotli
REQUIRED_PACKAGES += library/pcre2
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += shell/bash
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/libdaq
REQUIRED_PACKAGES += system/library/libdnet
REQUIRED_PACKAGES += system/library/libpcap
REQUIRED_PACKAGES += system/library/math
