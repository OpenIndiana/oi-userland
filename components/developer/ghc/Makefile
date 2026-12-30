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
# GHC is written in Haskell, so an installed GHC and cabal are needed to build
# it.  GHC 9.10 can be built by GHC 9.6 or newer.  To use tools from another
# place run:
#
#	gmake COMPONENT_BOOTSTRAP=no BOOTSTRAP=yes \
#		GHC=/path/to/ghc CABAL=/path/to/cabal ...
#

BUILD_STYLE =		justmake
USE_PARALLEL_BUILD =	yes
COMPONENT_BOOTSTRAP =	yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		ghc
COMPONENT_VERSION =		9.10.3
COMPONENT_SUMMARY =		The Glasgow Haskell Compiler
COMPONENT_PROJECT_URL =		https://www.haskell.org/ghc/
COMPONENT_SRC =			$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE =		$(COMPONENT_SRC)-src.tar.xz
COMPONENT_ARCHIVE_HASH =	\
	sha256:d266864b9e0b7b741abe8c9d6a790d7c01c21cf43a1419839119255878ebc59a
COMPONENT_ARCHIVE_URL =		\
	https://downloads.haskell.org/ghc/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI =		developer/lang/ghc
COMPONENT_CLASSIFICATION =	Development/Other Languages
COMPONENT_LICENSE =		BSD-3-Clause
COMPONENT_LICENSE_FILE =	LICENSE

# The upstream test suite is not wired up yet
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

# Hadrian, the GHC build system, needs a few packages from Hackage.  The index
# state is the one from hadrian/cabal.project.
CABAL_INDEX_STATE =	2025-02-03T15:14:19Z
CABAL_PROJECT_DIR =	$(SOURCE_DIR)/hadrian
CABAL_TARGETS =		exe:hadrian
include $(WS_MAKE_RULES)/cabal-vendor.mk

PKG_MACROS +=	GCC_VERSION=$(GCC_VERSION)

# These are stored in GHC settings and used for all Haskell builds, so avoid
# the ccache wrappers here.
GHC_TOOLS +=	CC=$(GCC_ROOT)/bin/gcc
GHC_TOOLS +=	CXX=$(GCC_ROOT)/bin/g++
GHC_TOOLS +=	LD=$(LD)
GHC_TOOLS +=	MergeObjsCmd=$(LD)
GHC_TOOLS +=	AR=/usr/bin/gar
GHC_TOOLS +=	RANLIB=/usr/bin/granlib
GHC_TOOLS +=	NM=/usr/bin/gnm

GHC_ENV +=	PATH="$(dir $(GHC)):$(PATH.gnu)"
GHC_ENV +=	LC_ALL=en_US.UTF-8
# GNU ar supports @file, but GHC then expects it from our ld too
GHC_ENV +=	fp_cv_prog_ar_supports_atfile=no
# ipkg zones have no /dev/timerfd until the global zone has the fix for the
# ipkg brand.  Without timerfd the GHC runtime uses a thread for its timer.
GHC_ENV +=	ac_cv_header_sys_timerfd_h=no

LIBFFI_INCDIR =	$(shell $(ENV) PKG_CONFIG_PATH=$(USRLIBDIR64)/pkgconfig \
			pkg-config --variable=includedir libffi)

COMPONENT_CONFIGURE_ACTION = \
	cd $(@D) ; $(ENV) $(GHC_ENV) ./configure \
		--prefix=$(USRDIR) \
		--disable-dtrace \
		--with-system-libffi \
		--with-ffi-includes=$(LIBFFI_INCDIR) \
		--with-ffi-libraries=$(USRLIBDIR64) \
		--with-gmp-libraries=$(USRLIBDIR64) \
		--with-curses-includes=$(USRINCDIR)/ncurses \
		--with-curses-libraries=$(USRLIBDIR64) \
		GHC=$(GHC) $(GHC_TOOLS)

# Hadrian needs to be built first
HADRIAN_CABAL = $(ENV) $(CABAL_ENV) $(CABAL_OFFLINE_ENV) \
	$(CABAL) --store-dir=$(@D)/.cabal-store
COMPONENT_PRE_BUILD_ACTION = \
	cd $(@D)/hadrian ; \
	$(HADRIAN_CABAL) build $(CABAL_BUILD_ARGS) \
		--jobs=$(PARALLEL_JOBS) $(CABAL_TARGETS) && \
	$(CP) "$$($(HADRIAN_CABAL) list-bin $(CABAL_BUILD_ARGS) \
		$(CABAL_TARGETS))" $(@D)/hadrian.bin

# Put a hash into the names of the libraries, so cabal does not reuse packages in
# the user's home directory that were built with incompatible libraries.  When
# the hashes change replace them in the manifest.
#
# Profiling libraries are not built because they double the build time and size.
COMPONENT_BUILD_ACTION = \
	cd $(@D) ; $(ENV) $(GHC_ENV) ./hadrian.bin -j$(PARALLEL_JOBS) \
		--hash-unit-ids \
		--flavour=perf+no_profiled_libs --docs=none binary-dist-dir

COMPONENT_INSTALL_ACTION = \
	cd $(@D)/_build/bindist/$(COMPONENT_SRC)-* && \
	$(ENV) $(GHC_ENV) ./configure --prefix=$(USRDIR) --libdir=$(USRLIBDIR) \
		$(GHC_TOOLS) && \
	$(ENV) $(GHC_ENV) $(GMAKE) install DESTDIR=$(PROTO_DIR)

# Manually added dependencies
REQUIRED_PACKAGES += developer/gcc-$(GCC_VERSION)
REQUIRED_PACKAGES += developer/gnu-binutils
REQUIRED_PACKAGES += developer/linker
REQUIRED_PACKAGES += system/header

# Auto-generated dependencies
REQUIRED_PACKAGES += library/gmp
REQUIRED_PACKAGES += library/libffi
REQUIRED_PACKAGES += library/ncurses
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
