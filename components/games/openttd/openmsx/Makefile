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
# docs/license.txt is generated from this file during the build.
COMPONENT_LICENSE_FILE=	docs/license.ptxt
COMPONENT_SUMMARY=	Opensource music set for OpenTTD
COMPONENT_CLASSIFICATION=	Applications/Games

TEST_TARGET=	$(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

# The build edits and removes files in the tree; work on a copy.
CLONEY_ARGS=	CLONEY_MODE="copy"

# The helper scripts start with "#! /usr/bin/env python", which is not
# installed on OpenIndiana; run them with the build Python.
COMPONENT_PRE_BUILD_ACTION += \
	$(GSED) -i -e '1s|^\#! */usr/bin/env python$$|\#!$(PYTHON)|' \
		$(@D)/scripts/*.py ;

# scripts/translations.sh uses grep -a, which only GNU grep knows.
PATH=	$(PATH.gnu)

# The source archive also carries a pre-generated openmsx.obm; remove it so
# the base set description is generated from the sources.
COMPONENT_PRE_BUILD_ACTION += $(RM) $(@D)/openmsx.obm ;

# The upstream build collects the base set in $(BASESET)/; OpenTTD
# finds base sets in its global data directory.
BASESET=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
OPENTTD_BASESET_DIR=	$(PROTOUSRSHAREDIR)/openttd/baseset/$(BASESET)
COMPONENT_INSTALL_ACTION = \
	$(MKDIR) $(OPENTTD_BASESET_DIR) ; \
	$(CP) $(@D)/$(BASESET)/* $(OPENTTD_BASESET_DIR)

# Build tools
REQUIRED_PACKAGES += runtime/python-$(subst .,,$(PYTHON_VERSION))
REQUIRED_PACKAGES += shell/bash

# Auto-generated dependencies
