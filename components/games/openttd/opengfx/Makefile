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

BUILD_STYLE=	archive
BUILD_BITS=	NO_ARCH
include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		opengfx
COMPONENT_VERSION=	8.0
COMPONENT_PROJECT_URL=	https://github.com/OpenTTD/OpenGFX
COMPONENT_FMRI=		games/openttd/$(COMPONENT_NAME)
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC)-all.zip
COMPONENT_ARCHIVE_HASH=	\
	sha256:43a0c1dabf39cb865394f3a6cc36d4da5c10ecfaaf55652043104806810903be
COMPONENT_ARCHIVE_URL=	https://cdn.openttd.org/$(COMPONENT_NAME)-releases/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_LICENSE=	GPL-2.0-only
COMPONENT_LICENSE_FILE=	license.txt
COMPONENT_SUMMARY=	Opensource graphics set for OpenTTD
COMPONENT_CLASSIFICATION=	Applications/Games

TEST_TARGET=	$(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

# The release zip holds a single tar with the base set files.
COMPONENT_POST_UNPACK_ACTION += \
	$(GTAR) -C $(COMPONENT_DIR) -xf $(COMPONENT_DIR)/$(COMPONENT_SRC).tar ; \
	$(RM) $(COMPONENT_DIR)/$(COMPONENT_SRC).tar ;

# OpenTTD finds base sets in its global data directory.
OPENTTD_BASESET_DIR=	$(PROTOUSRSHAREDIR)/openttd/baseset/$(COMPONENT_SRC)

build:	prep

install: build
	$(MKDIR) $(OPENTTD_BASESET_DIR)
	$(CP) $(SOURCE_DIR)/* $(OPENTTD_BASESET_DIR)

# Auto-generated dependencies
