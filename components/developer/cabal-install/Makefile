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

#
# cabal is needed to build itself.  See the ghc component for how to build it
# with GHC and cabal that are not installed in /usr/bin.
#

BUILD_STYLE =		cabal
USE_PARALLEL_BUILD =	yes
COMPONENT_BOOTSTRAP =	yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		cabal-install
HUMAN_VERSION =			3.18.2.0
COMPONENT_SUMMARY =		The command-line interface for Cabal and Hackage
COMPONENT_PROJECT_URL =		https://www.haskell.org/cabal/
COMPONENT_ARCHIVE_HASH =	\
	sha256:1d55fea99bf82b2f4a2ae51bd47313167048ba05aac6290a30752d91cd5f7cb8
COMPONENT_FMRI =		developer/build/cabal-install
COMPONENT_CLASSIFICATION =	Development/Distribution Tools
COMPONENT_LICENSE =		BSD-3-Clause
COMPONENT_LICENSE_FILE =	LICENSE

CABAL_EXECUTABLES =	cabal
CABAL_INDEX_STATE =	2026-12-27T11:14:43Z

# Tests need the whole cabal repository
TEST_TARGET = $(NO_TESTS)

# Set COMPONENT_BOOTSTRAP to "yes" to build with the GHC and cabal from the
# ghc-bootstrap package in /opt instead of the packaged ones in /usr.
ifeq ($(strip $(COMPONENT_BOOTSTRAP)),yes)
BOOTSTRAP =		yes
GHC =			/opt/ghc-bootstrap/bin/ghc
CABAL =			/opt/ghc-bootstrap/bin/cabal
REQUIRED_PACKAGES +=	developer/lang/ghc-bootstrap
endif

include $(WS_MAKE_RULES)/common.mk

COMPONENT_POST_INSTALL_ACTION += \
	$(MKDIR) $(PROTO_DIR)$(USRSHAREDIR)/bash-completion/completions ; \
	$(CP) $(SOURCE_DIR)/bash-completion/cabal \
		$(PROTO_DIR)$(USRSHAREDIR)/bash-completion/completions ;

# Auto-generated dependencies
REQUIRED_PACKAGES += library/gmp
REQUIRED_PACKAGES += library/libffi
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
