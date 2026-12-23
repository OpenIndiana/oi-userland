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
# Copyright 2016 Adam Stevko
#
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		goaccess
COMPONENT_VERSION=	1.13.1
COMPONENT_SUMMARY=	GoAccess is an open source real-time web log analyzer and interactive viewer that runs in a terminal in *nix systems or through your browser.
COMPONENT_PROJECT_URL=	https://goaccess.io/
COMPONENT_FMRI=		web/goaccess
COMPONENT_CLASSIFICATION=Web Services/Application and Web Servers
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL=	https://tar.goaccess.io/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH= sha256:52d4ccaecba4d17342f5c2eb7a89f1ba23b3218289d79f598497d0b36feeeaaf
COMPONENT_LICENSE=	MIT
COMPONENT_LICENSE_FILE=	$(COMPONENT_NAME).license

include $(WS_MAKE_RULES)/common.mk

CLONEY_MODE= symlink

CONFIGURE_OPTIONS += --enable-geoip=legacy

CFLAGS += -I/usr/include/ncurses

# Auto-generated dependencies
REQUIRED_PACKAGES += database/geoip
REQUIRED_PACKAGES += library/ncurses
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
