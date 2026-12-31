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
# Fetching Haskell dependencies from Hackage
#
# This is included by the cabal build style.  Components that use another build
# style but need cabal can include it after common.mk.
#
# Everything is downloaded before the build starts, and the build itself runs
# offline.  To always get the same versions a component needs to set
# CABAL_INDEX_STATE to a Hackage timestamp.  Versions can be pinned further
# with files/cabal.project.freeze.
#
# Packages that are needed only by tests are downloaded if the test suites are
# added to CABAL_FETCH_TARGETS and --enable-tests to CABAL_BUILD_ARGS.
#

# Common cabal directory used as a cache for the Hackage index and packages
CABAL_ARCHIVES ?= $(USERLAND_ARCHIVES)/.cabal

# The full path to the compiler and cabal
GHC ?= /usr/bin/ghc
CABAL ?= /usr/bin/cabal
CABAL_REQUIRED_PACKAGES += developer/lang/ghc
CABAL_REQUIRED_PACKAGES += developer/build/cabal-install
REQUIRED_PACKAGES += $(CABAL_REQUIRED_PACKAGES)
# Use BOOTSTRAP=yes to build with GHC and CABAL that are not packaged
BOOTSTRAP_SKIP_REQUIRED_PACKAGES += $(CABAL_REQUIRED_PACKAGES)

# Directory with the cabal project
CABAL_PROJECT_DIR ?= $(SOURCE_DIR)$(COMPONENT_SUBDIR:%=/%)

# Scratch directory for the download step
CABAL_FETCH_DIR = $(SOURCE_DIR)-cabal-fetch
CLEAN_PATHS += $(CABAL_FETCH_DIR)

# Do not use anything from the user's home directory
CABAL_ENV += CABAL_DIR=$(CABAL_ARCHIVES)
CABAL_ENV += GHC_ENVIRONMENT=-
CABAL_ENV += PATH="$(dir $(GHC)):$(PATH.gnu)"
# GHC uses the locale to decode source files
CABAL_ENV += LC_ALL=en_US.UTF-8
CABAL_ENV += PKG_CONFIG_PATH="$(PKG_CONFIG_PATH)"

# The --offline option of cabal rejects packages from Hackage even if they are
# already downloaded.  Use a proxy that does not exist to make sure that nothing
# is downloaded after the download step.
CABAL_OFFLINE_ENV += http_proxy=http://127.0.0.1:9
CABAL_OFFLINE_ENV += https_proxy=http://127.0.0.1:9

CABAL_BUILD_ARGS += --with-compiler=$(GHC)
CABAL_BUILD_ARGS += --index-state="$(CABAL_INDEX_STATE)"

# Files we want to add to the project
CABAL_PROJECT_FILES = $(wildcard files/cabal.project files/cabal.project.*)

# What to download the dependencies for
CABAL_FETCH_TARGETS ?= $(CABAL_TARGETS)

# Download all dependencies
$(SOURCE_DIR)/.cabal-fetched: private BITS = 64
$(SOURCE_DIR)/.cabal-fetched: $(SOURCE_DIR)/.prep $(CABAL_PROJECT_FILES)
	$(call check-prereqs,$(SOURCE_DIR)/.prep $(CABAL_PROJECT_FILES))
	$(if $(strip $(CABAL_INDEX_STATE)),,$(error CABAL_INDEX_STATE is not set))
	$(if $(strip $(CABAL_PROJECT_FILES)),$(CP) $(CABAL_PROJECT_FILES) $(CABAL_PROJECT_DIR))
	$(MKDIR) $(CABAL_ARCHIVES)
	$(ENV) $(CABAL_ENV) $(CABAL) update "hackage.haskell.org,$(CABAL_INDEX_STATE)"
	cd $(CABAL_PROJECT_DIR) ; $(ENV) $(CABAL_ENV) \
		$(CABAL) build $(CABAL_BUILD_ARGS) --builddir=$(CABAL_FETCH_DIR) \
			--only-download $(CABAL_FETCH_TARGETS)
	$(TOUCH) $@

$(BUILD_DIR_64)/.configured: $(SOURCE_DIR)/.cabal-fetched

cabal-fetch: $(SOURCE_DIR)/.cabal-fetched

prep:: $(SOURCE_DIR)/.cabal-fetched

.PHONY: cabal-fetch
