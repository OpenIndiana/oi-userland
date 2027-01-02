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
# Copyright 2023 Klaus Ziegler
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		ngrep
COMPONENT_VERSION=	1.49.0
COMPONENT_SUMMARY=	ngrep strives to provide most of GNU grep common features, applying them to the network layer
COMPONENT_PROJECT_URL=	https://github.com/jpr5/ngrep
COMPONENT_FMRI=		diagnostic/ngrep
COMPONENT_CLASSIFICATION= Applications/Internet
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL= \
  $(COMPONENT_PROJECT_URL)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH=	\
  sha256:6c94b31681316b7469a3ace92d2aeec7c9f490bd6782453dff2ade0e289a3348
COMPONENT_LICENSE=	BSD
COMPONENT_ANITYA_ID=	2084

include $(WS_MAKE_RULES)/common.mk

CLONEY_MODE= symlink

CONFIGURE_OPTIONS += --enable-ipv6
CONFIGURE_OPTIONS += --enable-pcre
CONFIGURE_OPTIONS += --with-dropprivs-user=nobody

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/libpcap
