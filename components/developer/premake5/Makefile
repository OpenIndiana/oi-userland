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

COMPONENT_NAME=		premake5
COMPONENT_VERSION=	5.0.0
COMPONENT_REVISION=	1
COMPONENT_SUMMARY=	Premake - build script generator
COMPONENT_DESCRIPTION=	Premake reads a project description written in Lua and generates project files for make, ninja, Xcode, Visual Studio and others.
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

include $(WS_MAKE_RULES)/common.mk

# premake takes its version from "git describe --tag --exact-match" and
# falls back to git-tags.txt from the archive.  Keep git from finding the
# oi-userland checkout around the build directory: when that sits on a tag
# (as on the build server), premake reports the tag as its own version.
COMPONENT_BUILD_ENV +=		GIT_CEILING_DIRECTORIES="$(BUILD_DIR)"

# Bootstrap.mak builds a minimal premake first, which then generates the
# makefiles for the real one. curl and zlib/libzip come from the system.
# Lua stays the copy in contrib/ (upstream's default).  premake's binary
# modules need contrib/luashim, which reads Lua internals (lstate.h, which
# the system Lua does not install), so upstream builds luashim and the
# binary modules only with the contrib Lua.
COMPONENT_BUILD_ARGS +=		-f Bootstrap.mak
COMPONENT_BUILD_ARGS +=		CC="$(CC)"
COMPONENT_BUILD_ARGS +=		CFLAGS="$(CFLAGS)"
COMPONENT_BUILD_ARGS +=		CONFIG=release
COMPONENT_BUILD_ARGS +=		PREMAKE_OPTS="--curl-src=system --zlib-src=system --no-luasocket"
COMPONENT_BUILD_TARGETS =	solaris

COMPONENT_INSTALL_ACTION = \
	$(INSTALL) -D -m 0555 $(@D)/bin/release/premake5 \
		$(PROTOUSRBINDIR)/premake5

COMPONENT_TEST_CMD =		$(@D)/bin/release/premake5
COMPONENT_TEST_TARGETS =	test
# Keep the line each test suite ends with ("[----------] <n> tests from
# <suite> (<t> ms total)"; it also starts with one, without the time), the
# totals and every failed test; drop the timings, which change every run.
COMPONENT_TEST_TRANSFORMS += \
	'-n' \
	'-e "/^\[----------\]/s/ ([0-9]* ms total)//p"' \
	'-e "s/ ([0-9]* ms\( total\)*)//"' \
	'-e "/^\[==========\]/p"' \
	'-e "/^\[  PASSED  \]/p"' \
	'-e "/^\[  FAILED  \]/p"'

update-license-file: patch
	( \
		printf -- '--- premake (LICENSE.txt) -------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/LICENSE.txt ; \
		printf -- '\n\n--- Lua (contrib/lua/src/lua.h) -------------------------------------------\n\n' ; \
		$(GSED) -n -e '/^\* Copyright (C) 1994/,/^\*\*\*\*/{/^\*\*\*\*/d;s/^\*\( \|$$\)//;p}' \
			$(SOURCE_DIR)/contrib/lua/src/lua.h \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# Auto-generated dependencies
REQUIRED_PACKAGES += library/libzip
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += web/curl
