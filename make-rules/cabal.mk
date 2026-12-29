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
# cabal build style
#
# Cabal is the Haskell package manager used to download, compile, and install
# Haskell packages and their dependencies.
#
# Dependencies are linked statically into the resulting programs, so there is
# no need to package Haskell libraries.
#
# Only programs are installed.  Data files need to be embedded in the program.
#
# Set CABAL_EXECUTABLES to the list of programs to install.  The default is the
# component name.
#

CABAL_EXECUTABLES ?= $(COMPONENT_NAME)
CABAL_TARGETS ?= $(CABAL_EXECUTABLES:%=exe:%)

include $(WS_MAKE_RULES)/cabal-vendor.mk

# Keep built dependencies with the component
CABAL_CMD = $(CABAL) --store-dir=$(@D)/.cabal-store

# GHC merges object files with "ld -r".  With map.pagealign the linker aligns
# .init_array there to the page size, so the array in the final program is padded
# with null pointers and the program crashes on start.
LD_MAP_PAGEALIGN =

# Configure
CLONEY_MODE = copy
COMPONENT_CONFIGURE_ACTION = true

# Build
COMPONENT_BUILD_CMD = $(CABAL_CMD) build
COMPONENT_BUILD_ARGS += $(CABAL_BUILD_ARGS)
COMPONENT_BUILD_ARGS += --jobs=$(PARALLEL_JOBS)
COMPONENT_BUILD_TARGETS += $(CABAL_TARGETS)
COMPONENT_BUILD_ENV += $(CABAL_ENV) $(CABAL_OFFLINE_ENV)

# Install
COMPONENT_INSTALL_ACTION = \
	$(MKDIR) $(PROTOUSRBINDIR) ; \
	cd $(@D)$(COMPONENT_SUBDIR:%=/%) ; \
	for e in $(CABAL_EXECUTABLES) ; do \
		$(INSTALL) -m 0755 "$$($(ENV) $(CABAL_ENV) $(CABAL_OFFLINE_ENV) \
			$(CABAL_CMD) list-bin \
			$(CABAL_BUILD_ARGS) exe:$$e)" \
			$(PROTOUSRBINDIR)/$$e || exit 1 ; \
		$(STRIP) $(PROTOUSRBINDIR)/$$e || exit 1 ; \
	done

# Test
COMPONENT_TEST_CMD = $(CABAL_CMD) test
COMPONENT_TEST_ARGS += $(CABAL_BUILD_ARGS)
COMPONENT_TEST_TARGETS =
COMPONENT_TEST_ENV += $(CABAL_ENV) $(CABAL_OFFLINE_ENV)

# Remove the build log and the paths from test results
COMPONENT_TEST_TRANSFORMS += "-e '0,/^Running [0-9]* test suites/d'"
COMPONENT_TEST_TRANSFORMS += "-e '/^Test suite logged to:/,+1d'"

# Cleanup
CLEAN_PATHS += $(SOURCE_DIR) $(BUILD_DIR)

# Use common rules
USE_COMMON_RULES = yes
