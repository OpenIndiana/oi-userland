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

BUILD_STYLE=		cmake
USE_DEFAULT_TEST_TRANSFORMS=	yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		miniupnpc
COMPONENT_VERSION=	2.3.5
COMPONENT_SUMMARY=	miniupnpc - UPnP IGD client library
COMPONENT_PROJECT_URL=	https://miniupnp.tuxfamily.org/
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:b9a1e57233216c5f62572de6d628e73e910f50cdb71e9c0eb89b169ce154d256
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)files/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		library/miniupnpc
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_LICENSE=	BSD-3-Clause
COMPONENT_LICENSE_FILE=	LICENSE

include $(WS_MAKE_RULES)/common.mk

CMAKE_OPTIONS +=	-DCMAKE_BUILD_TYPE=Release
CMAKE_OPTIONS +=	-DUPNPC_BUILD_STATIC=OFF

# CMake names the tools after the library flavour they link (-shared);
# install them under their usual names, as upstream's Makefile does.
COMPONENT_POST_INSTALL_ACTION += \
	$(MV) $(PROTOUSRBINDIR)/upnpc-shared $(PROTOUSRBINDIR)/upnpc ; \
	$(MV) $(PROTOUSRBINDIR)/upnp-listdevices-shared \
		$(PROTOUSRBINDIR)/upnp-listdevices ; \
	$(MV) $(PROTOUSRBINDIR)/external-ip.sh $(PROTOUSRBINDIR)/external-ip ;

# Auto-generated dependencies
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
