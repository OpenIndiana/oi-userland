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

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		enet
COMPONENT_VERSION=	1.3.18
COMPONENT_SUMMARY=	ENet - reliable UDP networking library
COMPONENT_DESCRIPTION=	ENet provides a thin, simple and robust network communication layer on top of UDP, with optional reliable, in-order delivery of packets.
COMPONENT_PROJECT_URL=	http://enet.bespin.org/
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:2a8a0c5360d68bb4fcd11f2e4c47c69976e8d2c85b109dd7d60b1181a4f85d36
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)download/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		library/enet
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_LICENSE=	MIT
COMPONENT_LICENSE_FILE=	LICENSE

# There is no test suite.
TEST_TARGET=	$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# patches/01-socket-libs.patch changes configure.ac
COMPONENT_PREP_ACTION +=	(cd $(@D) && $(ENV) PATH="$(PATH)" autoreconf -fiv)

CONFIGURE_OPTIONS +=	--disable-static

# struct msghdr has msg_flags only in the X/Open sockets interface; with
# it enet detects truncated datagrams (MSG_TRUNC).
CFLAGS +=	$(XPG6MODE)

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
