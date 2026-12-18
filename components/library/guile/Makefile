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
# Copyright 2017 Gary Mills
# Copyright 2019 Michal Nowak
# Copyright (c) 2011, 2012, Oracle and/or its affiliates. All rights reserved.
#

BUILD_BITS= 64_and_32
BUILD_STYLE= configure
USE_COMMON_TEST_MASTER= no
include ../../../make-rules/shared-macros.mk

# bug at: https://bugs.gentoo.org/676468
ifeq ($(MACH),sparc)
ADDITIONAL_PATCHES += patches/sparc32bit.sparc
COMPONENT_POST_UNPACK_ACTION= \
	( cd $(COMPONENT_SRC)/prebuilt/32-bit-big-endian ; \
		find . -name \*.go -exec rm {} \; )
endif

COMPONENT_NAME=		guile
COMPONENT_VERSION=	3.0.12
COMPONENT_REVISION=	1
COMPONENT_SUMMARY=	GNU guile utility
COMPONENT_PROJECT_URL=	https://www.gnu.org/software/guile/
COMPONENT_CLASSIFICATION= Development/Other Languages
COMPONENT_FMRI=		library/guile
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH= sha256:3054cf7d383eb94c3e197e0cfb1389c3da07d2259a918a4166eb257badba5359
COMPONENT_ARCHIVE_URL=	https://ftp.gnu.org/pub/gnu/guile/$(COMPONENT_ARCHIVE)
COMPONENT_LICENSE=	GPLv3.0, LGPLv3.0, GFDLv1.3
COMPONENT_LICENSE_FILE=	COPYING

CONFIGURE_FIX_LIBTOOL_RPATH = no

include $(WS_MAKE_RULES)/common.mk

CFLAGS += -Wno-error=incompatible-pointer-types
CFLAGS += -Wno-error=implicit-function-declaration
CXXFLAGS += -Wno-error=incompatible-pointer-types

CONFIGURE_ENV+= CPP="$(GCC_ROOT)/bin/gcc -E"
CONFIGURE_ENV.64 += LT_SYS_LIBRARY_PATH="/lib/$(MACH64):$(USRLIBDIR.64)"

CONFIGURE_OPTIONS.64 += --libexecdir=$(USRLIBDIR.64)
CONFIGURE_OPTIONS.64 +=	--with-libgmp-prefix=$(USRLIBDIR.64)
CONFIGURE_OPTIONS.64 +=	--with-libunistring-prefix=$(USRLIBDIR.64)
CONFIGURE_OPTIONS.64 +=	--with-libreadline-prefix=$(USRLIBDIR.64)
CONFIGURE_OPTIONS +=	LIBS="-lsocket -lnsl"
CONFIGURE_OPTIONS +=	--disable-dependency-tracking
CONFIGURE_OPTIONS +=	--disable-static 
CONFIGURE_OPTIONS +=	--disable-error-on-warning
# guile enables link time optimization by default when the compiler accepts
# -flto=auto.  The LTRANS link step then fails on illumos: ld cannot open the
# temporary /var/tmp/ccXXXX.ltransN.o files gcc passes to it, so libguile
# cannot be linked ("ld: fatal: file ... open failed: No such file or
# directory").  Keep LTO off.
CONFIGURE_OPTIONS +=	--disable-lto

ifeq ($(strip $(MACH)),i386)
CONFIGURE_OPTIONS +=	ac_cv_type_complex_double=no
endif

# It is imperative the timestamps of .scm and .go files be preserved, and .go
# file be newer than its source, or nothing works
PKGSEND_PUBLISH_OPTIONS += -T \*.scm -T \*.go
COMPONENT_POST_INSTALL_ACTION= (find $(PROTO_DIR) -name *.go -print0 | xargs -0 touch)

# Build dependencies
# The tests need an ISO-8859-1 locale to run in
TEST_REQUIRED_PACKAGES += locale/en-extra

COMPONENT_TEST_ARGS += -k

COMPONENT_TEST_TRANSFORMS = \
	"-e '/00-repl-server.test: repl-server: simple expression/d'" \
	"-e 's|closed: file [0-9a-f]*|closed: file ADDRESS|g'" \
	"-e '/posix.test: spawn: file not found/s|actual-value [0-9]*|actual-value EXIT|'" \
	'-n ' \
	'-e "/TOTAL:/p" ' \
	'-e "/SKIP:/p" ' \
	'-e "/PASS:/p" ' \
	'-e "/FAIL:/p" ' \
	'-e "/ERROR:/p" '

# The automake drivers of the individual tests interleave their output, so the
# relative order of the posix.test lines changes from run to run even though the
# set of lines is identical.
COMPONENT_TEST_COMPARE_CMD = $(SHELL) -c '$(GDIFF) -uNb <($(GSORT) "$$0") <($(GSORT) "$$1")'

# Auto-generated dependencies
REQUIRED_PACKAGES += $(READLINE_PKG)
REQUIRED_PACKAGES += $(READLINE_PKG)/32
REQUIRED_PACKAGES += library/gc
REQUIRED_PACKAGES += library/gmp
REQUIRED_PACKAGES += library/libffi
REQUIRED_PACKAGES += library/libunistring
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
