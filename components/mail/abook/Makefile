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
# Copyright (c) 2015 Matt Samudio
# Copyright (c) 2018 Michal Nowak
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		abook
COMPONENT_VERSION=	0.6.2
COMPONENT_SUMMARY=	abook addressbook program
COMPONENT_PROJECT_URL=	https://abook.sourceforge.net/
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:2d6bde2d2d03523f164f930e4fdec6025f3a94abe48a43706f543880a1a21ebe
COMPONENT_ARCHIVE_URL=	https://abook.sourceforge.net/devel/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		mail/$(COMPONENT_NAME)
COMPONENT_CLASSIFICATION=	Applications/Internet
COMPONENT_LICENSE=	GPLv3
COMPONENT_LICENSE_FILE=	COPYING

TEST= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

# The 0.6.2 upstream tarball is flat (no top-level directory); relocate the
# unpacked tree to $(COMPONENT_SRC) so SOURCE_DIR is correct.
UNPACK_ARGS=	-r $(COMPONENT_SRC)

CPPFLAGS += -I/usr/include/ncurses
CONFIGURE_ENV += CPPFLAGS="$(CPPFLAGS) -fgnu89-inline"

COMPONENT_PRE_CONFIGURE_ACTION = (cp -r $(SOURCE_DIR)/* $(BUILD_DIR_$(BITS))/) 
COMPONENT_PREP_ACTION += ( cd $(@D) && autoreconf -fiv )
COMPONENT_BUILD_ARGS=
COMPONENT_BUILD_ENV += CC=$(CC)

# Auto-generated dependencies
REQUIRED_PACKAGES += $(READLINE_PKG)
REQUIRED_PACKAGES += library/ncurses
REQUIRED_PACKAGES += system/library
