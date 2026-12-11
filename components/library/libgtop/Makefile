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
# Copyright 2016 Alexander Pyhalov
# Copyright 2020 Marco van Wieringen
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		libgtop
HUMAN_VERSION=		2.41.5
COMPONENT_SUMMARY=	Library to get system specific data
COMPONENT_ARCHIVE_HASH=	\
  sha256:e23e58345c8cd4db99138ca4fd68ea9030f8f68f74cca9d5a88dd480e5d42482
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_FMRI=		library/libgtop
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

TEST_TARGET= $(NO_TESTS)

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

COMPONENT_PREP_ACTION += (cd $(@D) && $(ENV) PATH="$(PATH)" $(AUTORECONF) -fi) ;

# config.status runs $(MAKE) to set up the automake dependency tracking
# files, which needs GNU make
CONFIGURE_ENV += MAKE="$(GMAKE)"

CONFIGURE_OPTIONS += --disable-static

COMPONENT_POST_INSTALL_ACTION += $(RM) $(PROTOUSRSHAREDIR)/info/dir ;

CONFIGURE_ENV    += PERL=$(PERL)
CONFIGURE_ENV    += PYTHON=$(PYTHON)

# Auto-generated dependencies
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += x11/library/libxau
