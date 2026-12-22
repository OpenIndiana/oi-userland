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
# Copyright 2019 Michal Nowak
#

BUILD_STYLE= cmake
USE_PARALLEL_BUILD = yes
DROP_STATIC_LIBRARIES = yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         x265
COMPONENT_VERSION=	4.4
COMPONENT_REVISION=	1
COMPONENT_SUMMARY=      High Efficiency Video Coding (HEVC)
COMPONENT_PROJECT_URL=  https://x265.org/
COMPONENT_SRC=          $(COMPONENT_NAME)_$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL=	https://github.com/Multicorewareinc/x265/releases/download/$(HUMAN_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH=	sha256:b33b181351b004994cc02a92b4d24f389c2d666caf5edb8a96a43422e0989aee
COMPONENT_FMRI=         library/video/x265
COMPONENT_CLASSIFICATION= System/Multimedia Libraries
COMPONENT_LICENSE=	GPL-2.0-only
COMPONENT_LICENSE_FILE= COPYING

COMPONENT_FMRI.libx265=		$(COMPONENT_FMRI)-$(subst .,,$(COMPONENT_VERSION))
COMPONENT_SUMMARY.libx265=	Runtime library for $(COMPONENT_SUMMARY) version $(COMPONENT_VERSION)

include $(WS_MAKE_RULES)/encumbered.mk
include $(WS_MAKE_RULES)/common.mk

COMPONENT_SUBDIR = source

CMAKE_OPTIONS += -DENABLE_PIC=ON
CMAKE_OPTIONS += -DENABLE_TESTS=ON

COMPONENT_TEST_CMD = test/TestBench

ifeq ($(MACH),sparc)
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
endif

# Manually added build dependencies
REQUIRED_PACKAGES += developer/assembler/nasm

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
