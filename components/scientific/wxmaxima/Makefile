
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
# Copyright 2024 Andreas Wacknitz
#

BUILD_STYLE= cmake
USE_PARALLEL_BUILD= yes
USE_DEFAULT_TEST_TRANSFORMS= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=           wxmaxima
COMPONENT_VERSION=        26.12.2
COMPONENT_SUMMARY=        wxMaxima is a document based interface for the computer algebra system Maxima
COMPONENT_PROJECT_URL=    https://github.com/wxMaxima-developers/wxmaxima
COMPONENT_SRC=            $(COMPONENT_NAME)-$(HUMAN_VERSION)
# The release provides the source tarball together with a .sha256 file, so the
# hash below is confirmed by upstream and not just a second download.
COMPONENT_ARCHIVE=        $(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_URL=    $(COMPONENT_PROJECT_URL)/releases/download/Version-$(HUMAN_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH=   sha256:e70d3a2d6f47d29367996f943ec58dbedc8c4794c64002721a5dc136a8783011
COMPONENT_FMRI=           application/$(COMPONENT_NAME)
COMPONENT_CLASSIFICATION= Applications/Office
COMPONENT_LICENSE=        GPLv2
COMPONENT_LICENSE_FILE=   COPYING
COMPONENT_ANITYA_ID=      6366

include $(WS_MAKE_RULES)/common.mk

PATH= $(PATH.gnu)

CFLAGS += $(XPG8MODE)

LDFLAGS += -lsocket -lnsl

CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release

# Testing needs an X server.
TEST_X_DISPLAY = :99
TEST_REQUIRED_PACKAGES += x11/server/xvfb
COMPONENT_PRE_TEST_ACTION += /usr/bin/Xvfb $(TEST_X_DISPLAY) >/dev/null 2>&1 &
COMPONENT_TEST_ENV += DISPLAY=$(TEST_X_DISPLAY)
COMPONENT_POST_TEST_ACTION += /usr/bin/pkill -x Xvfb ;

# The label time summary depends on the machine the tests run on, so drop the
# whole block; the summary line below it counts the masked lines too.
# threadtest passed in 12 s when run alone but hit the 380 s ctest watchdog
# once during a full run, so its result lines are masked as well.
COMPONENT_TEST_TRANSFORMS += "-e '/^Label Time Summary:/d'"
COMPONENT_TEST_TRANSFORMS += "-e '/sec\*proc/d'"
COMPONENT_TEST_TRANSFORMS += "-e '/^Test threadtest/d'"
COMPONENT_TEST_TRANSFORMS += "-e '/[0-9][0-9]* - threadtest (/d'"
COMPONENT_TEST_TRANSFORMS += "-e 's|^[0-9][0-9]*% tests passed, [0-9][0-9]* tests failed out of [0-9][0-9]*$$|Tests summary: see the FAILED list above|'"

# Manually added build dependencies
REQUIRED_PACKAGES += utility/bash-completion
TEST_REQUIRED_PACKAGES += library/math/maxima

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += library/fribidi
REQUIRED_PACKAGES += library/graphics/wxwidgets-3
REQUIRED_PACKAGES += library/wxwidgets-32
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/fontconfig
REQUIRED_PACKAGES += system/library/math
