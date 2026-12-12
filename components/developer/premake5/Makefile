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
# Copyright 2026 isoriano1968
#

BUILD_STYLE=		justmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		premake
COMPONENT_VERSION=	5.0.0
COMPONENT_SUMMARY=	Premake - build script generator
COMPONENT_PROJECT_URL=	https://premake.github.io/
COMPONENT_SRC=		premake-core-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:ed52d17463112d6b93bc6e34bb6e15c6332e1f313ad5259fdde60e270aa30aec
COMPONENT_ARCHIVE_URL=	\
	https://github.com/premake/premake-core/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_FMRI=		developer/build/premake5
COMPONENT_CLASSIFICATION=	Development/Distribution Tools
COMPONENT_LICENSE=	BSD-3-Clause AND MIT
COMPONENT_LICENSE_FILE=	premake5.license

include $(WS_MAKE_RULES)/common.mk

# Bootstrap.mak builds a minimal premake first, which then generates the
# makefiles for the real one. curl and zlib/libzip come from the system;
# Lua is the copy in contrib/, which premake's own C code extends.
COMPONENT_BUILD_ARGS +=		-f Bootstrap.mak
COMPONENT_BUILD_ARGS +=		CC="$(CC)"
# The generated makefiles build with -g, so the build directory ends up in
# the debug information; map it away.  GNU as writes the working directory
# into the DWARF 5 line table itself (gcc does not pass it), so give the
# assembler the same map.
PREMAKE_PREFIX_MAP=	-ffile-prefix-map=$(COMPONENT_DIR)/= \
			-Wa,--debug-prefix-map,$(COMPONENT_DIR)/=
COMPONENT_BUILD_ARGS +=		CFLAGS="$(CFLAGS) $(PREMAKE_PREFIX_MAP)"
COMPONENT_BUILD_ARGS +=		CONFIG=release
COMPONENT_BUILD_ARGS +=		PREMAKE_OPTS="--curl-src=system --zlib-src=system --no-luasocket"
COMPONENT_BUILD_TARGETS =	solaris

COMPONENT_INSTALL_ACTION = \
	$(INSTALL) -D -m 0555 $(@D)/bin/release/premake5 \
		$(PROTOUSRBINDIR)/premake5

COMPONENT_TEST_CMD =		$(@D)/bin/release/premake5
COMPONENT_TEST_TARGETS =	test
COMPONENT_TEST_TRANSFORMS += \
	'-n' \
	'-e "s/ ([0-9]* ms total)//"' \
	'-e "/^\[==========\]/p"' \
	'-e "/^\[  PASSED  \]/p"' \
	'-e "/^\[  FAILED  \]/p"'

update-license-file: patch
	( \
		printf -- '--- premake (LICENSE.txt) -------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/LICENSE.txt ; \
		printf -- '\n\n--- Lua (contrib/lua/src/lua.h) -------------------------------------------\n\n' ; \
		$(GSED) -n -e '/^\* Copyright (C) 1994/,/^\*\*\*\*/p' \
			$(SOURCE_DIR)/contrib/lua/src/lua.h \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# Auto-generated dependencies
REQUIRED_PACKAGES += library/libzip
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += web/curl
