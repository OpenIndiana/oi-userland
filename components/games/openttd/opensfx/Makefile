#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"). You may
# only use this file in accordance with the terms of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source. A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2016 Jim Klimov <jimklimov@gmail.com>
#

BUILD_STYLE=	justmake
BUILD_BITS=	NO_ARCH
include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		opensfx
COMPONENT_VERSION=	1.0.3
COMPONENT_PROJECT_URL=	https://github.com/OpenTTD/OpenSFX
COMPONENT_FMRI=		games/openttd/$(COMPONENT_NAME)
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)-source
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH=	\
	sha256:43cacb3ca2d86e5729d19c7fcf2533e1bb9c9a32a39f515cf6cbe665ec32635c
COMPONENT_ARCHIVE_URL=	https://cdn.openttd.org/$(COMPONENT_NAME)-releases/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_LICENSE=	CC-BY-SA-3.0 AND (GPL-2.0-or-later OR CDDL-1.1)
COMPONENT_LICENSE_FILE=	docs/license.txt
COMPONENT_SUMMARY=	Opensource sound set for OpenTTD
COMPONENT_CLASSIFICATION=	Applications/Games

# The upstream check target compares grfid output with the shipped
# opensfx.obs; grfid comes with grfcodec, which OpenIndiana does not have.
TEST_TARGET=	$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# The build removes files in the tree; work on a copy.
CLONEY_MODE=	copy

# scripts/translations.sh uses grep -a, which only GNU grep knows.
PATH=	$(PATH.gnu)

# The source archive carries a generated opensfx.obs as the reference file
# for the upstream check target; remove it so the build generates it from
# the sources.
COMPONENT_PRE_BUILD_ACTION += $(RM) $(@D)/opensfx.obs ;

# The install target defaults to a directory in the user's home; OpenTTD
# finds base sets, also as tar archives, in its global data directory too.
COMPONENT_INSTALL_ARGS +=	INSTALL_DIR=$(PROTOUSRSHAREDIR)/openttd/baseset

# Build tools
# md5sum, which the build runs for the checksum of opensfx.cat
REQUIRED_PACKAGES += file/gnu-coreutils
REQUIRED_PACKAGES += games/openttd/catcodec
# The upstream Makefile sets SHELL := /bin/bash, and scripts/translations.sh
# is a bash script.
REQUIRED_PACKAGES += shell/bash

# Auto-generated dependencies
