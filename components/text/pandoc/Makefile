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
# Copyright 2026 Till Wegmueller
#

BUILD_STYLE =		cabal
USE_PARALLEL_BUILD =	yes

include ../../../make-rules/shared-macros.mk

# The pandoc program is in the pandoc-cli package.  The pandoc package contains
# the library only.
COMPONENT_NAME =		pandoc-cli
HUMAN_VERSION =			3.15
COMPONENT_SUMMARY =		Pandoc - universal document converter
COMPONENT_PROJECT_URL =		https://pandoc.org/
COMPONENT_ARCHIVE_HASH =	\
	sha256:ba9de6dbed52550dd270471f924d9b99d68cdefa7b7b3b563a03d65357d98c15
COMPONENT_FMRI =		text/pandoc
COMPONENT_CLASSIFICATION =	Applications/Office
COMPONENT_LICENSE =		GPL-2.0-or-later
COMPONENT_LICENSE_FILE =	COPYING.md

CABAL_EXECUTABLES =	pandoc
CABAL_INDEX_STATE =	2026-12-27T11:14:43Z

# There are no tests in pandoc-cli
TEST_TARGET = $(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

COMPONENT_POST_INSTALL_ACTION += \
	$(MKDIR) $(PROTOUSRSHAREMAN1DIR) ; \
	$(CP) $(SOURCE_DIR)/man/*.1 $(PROTOUSRSHAREMAN1DIR) ;

# Auto-generated dependencies
REQUIRED_PACKAGES += library/gmp
REQUIRED_PACKAGES += library/libffi
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
