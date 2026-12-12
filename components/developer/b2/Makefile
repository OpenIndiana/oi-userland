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
# Copyright 2026 Marcel Telka
#

BUILD_STYLE=justmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=			b2
COMPONENT_VERSION=		5.6.2
COMPONENT_SUMMARY=		B2 makes it easy to build C++ projects, everywhere
COMPONENT_PROJECT_URL=		https://www.bfgroup.xyz/b2/
COMPONENT_FMRI=			developer/build/b2
COMPONENT_CLASSIFICATION=	Development/Distribution Tools
COMPONENT_SRC=			$(COMPONENT_NAME)-$(HUMAN_VERSION)
COMPONENT_ARCHIVE=		$(COMPONENT_SRC).tar.bz2
COMPONENT_ARCHIVE_URL=		https://github.com/bfgroup/b2/releases/download/$(HUMAN_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH=		sha256:f188023fb13c1a00e1decbf73d9a01dec244a53096973f82cf43b5568af4c42a
COMPONENT_LICENSE=		BSL-1.0
COMPONENT_LICENSE_FILE=		LICENSE.txt

include $(WS_MAKE_RULES)/common.mk

# Testing fails with the default symlink cloney
CLONEY_MODE = copy

COMPONENT_BUILD_CMD = ./bootstrap.sh
COMPONENT_BUILD_ARGS =
COMPONENT_BUILD_TARGETS =

COMPONENT_INSTALL_CMD = ./b2
COMPONENT_INSTALL_ARGS =
COMPONENT_INSTALL_ARGS += --prefix=$(PROTOUSRDIR)
COMPONENT_INSTALL_ARGS += toolset=gcc
COMPONENT_INSTALL_TARGETS = install

COMPONENT_TEST_ENV += PYTHON="$(PYTHON)"
COMPONENT_TEST_CMD = ./b2
COMPONENT_TEST_ARGS = toolset=gcc
COMPONENT_TEST_TARGETS = test

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += system/library
