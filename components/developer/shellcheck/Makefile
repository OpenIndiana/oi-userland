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

COMPONENT_NAME =		ShellCheck
HUMAN_VERSION =			0.12.0
COMPONENT_SUMMARY =		Static analysis and linting tool for shell scripts
COMPONENT_PROJECT_URL =		https://www.shellcheck.net/
COMPONENT_ARCHIVE_HASH =	\
	sha256:a82490087c5ab6b9992ad2db05c0966c92a7522e9f3493ff2e416904e44e30e9
COMPONENT_FMRI =		developer/shellcheck
COMPONENT_CLASSIFICATION =	Development/Other Languages
COMPONENT_LICENSE =		GPL-3.0-or-later
COMPONENT_LICENSE_FILE =	LICENSE

CABAL_EXECUTABLES =	shellcheck
CABAL_INDEX_STATE =	2026-12-27T11:14:43Z
CABAL_BUILD_ARGS +=	--enable-tests
CABAL_FETCH_TARGETS =	$(CABAL_TARGETS) test:test-shellcheck

include $(WS_MAKE_RULES)/common.mk

PANDOC ?= /usr/bin/pandoc

# The man page is distributed as markdown only
COMPONENT_POST_INSTALL_ACTION += \
	$(MKDIR) $(PROTOUSRSHAREMAN1DIR) ; \
	$(ENV) LC_ALL=en_US.UTF-8 $(PANDOC) -s -f markdown-smart -t man \
		$(SOURCE_DIR)/shellcheck.1.md \
		-o $(PROTOUSRSHAREMAN1DIR)/shellcheck.1 ;

# There are thousands of tests, so keep only those that do not pass
COMPONENT_TEST_TRANSFORMS += "-e '/^=== prop_/{N;/+++ OK, passed [0-9]* test/d}'"
COMPONENT_TEST_TRANSFORMS += "-e '/^\$$/d'"

# Manually added build dependencies
REQUIRED_PACKAGES += text/pandoc

# Auto-generated dependencies
REQUIRED_PACKAGES += library/gmp
REQUIRED_PACKAGES += library/libffi
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
