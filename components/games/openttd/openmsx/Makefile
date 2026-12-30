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

COMPONENT_NAME=		openmsx
COMPONENT_VERSION=	0.4.2
COMPONENT_PROJECT_URL=	https://github.com/OpenTTD/OpenMSX
COMPONENT_FMRI=		games/openttd/$(COMPONENT_NAME)
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)-source
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH=	\
	sha256:0f5196f9045c9123ed9207930a73871811654e46e7de2d079be8f8ee501ba840
COMPONENT_ARCHIVE_URL=	https://cdn.openttd.org/$(COMPONENT_NAME)-releases/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_LICENSE=	GPL-2.0-only
# The build generates license.txt from docs/license.ptxt and installs it
# with the base set.
COMPONENT_LICENSE_FILE=	usr/share/openttd/baseset/$(COMPONENT_NAME)-$(COMPONENT_VERSION)/license.txt
COMPONENT_SUMMARY=	Opensource music set for OpenTTD
COMPONENT_CLASSIFICATION=	Applications/Games

# The upstream check target needs grfid from grfcodec, which OpenIndiana
# does not have.
TEST_TARGET=	$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# The build edits and removes files in the tree; work on a copy.
CLONEY_MODE=	copy

# scripts/translations.sh uses grep -a, which only GNU grep knows.
PATH=	$(PATH.gnu)

# The source archive carries a generated openmsx.obm as the reference file
# for the upstream check target; remove it so the build generates it from
# the sources.
COMPONENT_PRE_BUILD_ACTION += $(RM) $(@D)/openmsx.obm ;

# The install target defaults to a directory in $HOME; OpenTTD finds base
# sets in its global data directory too.
COMPONENT_INSTALL_ARGS +=	INSTALL_DIR=$(PROTOUSRSHAREDIR)/openttd/baseset

# Build tools
REQUIRED_PACKAGES.python += runtime/python
# The upstream Makefile sets SHELL := /bin/bash, and scripts/translations.sh
# is a bash script.
REQUIRED_PACKAGES += shell/bash

# Auto-generated dependencies
