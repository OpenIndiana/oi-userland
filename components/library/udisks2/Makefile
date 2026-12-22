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
# Copyright 2026 Andreas Wacknitz
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         udisks
COMPONENT_VERSION=      2.12.1
COMPONENT_SUMMARY=      UDisks2 client library
COMPONENT_PROJECT_URL=  https://github.com/storaged-project/udisks
COMPONENT_SRC=          $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.bz2
COMPONENT_ARCHIVE_URL=  $(COMPONENT_PROJECT_URL)/releases/download/$(COMPONENT_NAME)-$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH= sha256:8ce6fec464c309d6413869b19bc7bc6e80491c36c9a7cb0bd03332712d5d2381
COMPONENT_FMRI=         library/udisks2
COMPONENT_CLASSIFICATION= System/Libraries
COMPONENT_LICENSE=      LGPL-2.1-or-later
COMPONENT_LICENSE_FILE= COPYING

DROP_STATIC_LIBRARIES=	yes

include $(WS_MAKE_RULES)/common.mk

# The udisks daemon is Linux only
CONFIGURE_OPTIONS += --disable-daemon
CONFIGURE_OPTIONS += --disable-introspection

# The optional modules (lvm2, iscsi, btrfs, lsm) are off by default and would
# pull in more Linux only dependencies.

# Auto-generated dependencies
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/polkit
