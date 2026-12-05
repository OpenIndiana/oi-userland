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
# Copyright 2026 Ignacio Soriano Hernandez
#

BUILD_BITS= NO_ARCH
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		hwdata
COMPONENT_VERSION=	0.414
COMPONENT_SUMMARY=	PNP vendor IDs (pnp.ids) from the hwdata project
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:553944a95d4ffedab13745a16a9fa552394f05b273b4a8318b11b0d456b23159
COMPONENT_ARCHIVE_URL=	https://github.com/vcrhonek/hwdata/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_PROJECT_URL=	https://github.com/vcrhonek/hwdata
COMPONENT_FMRI=		system/data/pnp-ids
COMPONENT_CLASSIFICATION=	System/Hardware
# The data is under GPL-2.0-or-later or XFree86 1.0, at the user's choice;
# we take GPL-2.0-or-later, whose text is in COPYING.
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	pnp-ids.license

include $(WS_MAKE_RULES)/common.mk

# hwdata's Makefile works only in its source directory:
# https://github.com/vcrhonek/hwdata/issues/89
CLONEY_MODE =

# Do not install the Linux modprobe.d/dist-blacklist.conf
CONFIGURE_OPTIONS +=	--disable-blacklist

# Only pnp.ids: pci.ids and usb.ids come with system/data/hardware-registry,
# and nothing here uses oui.txt or iab.txt.
COMPONENT_INSTALL_ARGS +=	IDFILES=pnp.ids

# The USB check runs lsusb in a podman container
COMPONENT_TEST_ENV +=		NO_DOCKER=1
# Drop the dates of pci.ids and usb.ids
COMPONENT_TEST_TRANSFORMS +=	'-e "/^CHECK date of/d" '
# upstream make check runs lspci
TEST_REQUIRED_PACKAGES +=	system/pciutils

update-license-file: patch
	( \
		$(CAT) $(SOURCE_DIR)/LICENSE ; \
		printf -- '\n\n--- COPYING ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# Auto-generated dependencies
