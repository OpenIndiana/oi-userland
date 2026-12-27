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
# Copyright 2016-2018 Aurelien Larcher
#

USE_DEFAULT_TEST_TRANSFORMS= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         hwloc
COMPONENT_VERSION_MAJOR=2.16
COMPONENT_VERSION=      $(COMPONENT_VERSION_MAJOR).0
COMPONENT_SUMMARY=      hwloc - Portable Hardware Locality
COMPONENT_PROJECT_URL=  https://www.open-mpi.org/projects/hwloc/
COMPONENT_FMRI=         developer/hwloc
COMPONENT_CLASSIFICATION=Development/High Performance Computing
COMPONENT_SRC=          $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.bz2
COMPONENT_ARCHIVE_URL= \
  https://download.open-mpi.org/release/hwloc/v$(COMPONENT_VERSION_MAJOR)/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH= sha256:ad05eb466b915a4f0e0228173d7e09974ac38760c38d5b6f060254c050fca12d
COMPONENT_LICENSE=      BSD-2
COMPONENT_ANITYA_ID=    13501

include $(WS_MAKE_RULES)/common.mk

CONFIGURE_OPTIONS += --enable-cairo
CONFIGURE_OPTIONS += --enable-cpuid
CONFIGURE_OPTIONS += --enable-libxml2
CONFIGURE_OPTIONS += --enable-pci
CONFIGURE_OPTIONS += --enable-netloc
CONFIGURE_OPTIONS += --enable-plugins


# Build dependencies
REQUIRED_PACKAGES += system/header/header-picl

# Auto-generated dependencies
REQUIRED_PACKAGES += diagnostic/scanpci
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += service/picl
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += x11/library/libx11
