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
# Copyright 2026 Till Wegmueller
#

#
# Component defaults for cabal build style
#

COMPONENT_VERSION ?=		$(HUMAN_VERSION)
COMPONENT_SRC ?=		$(COMPONENT_NAME)-$(HUMAN_VERSION)
COMPONENT_ARCHIVE ?=		$(COMPONENT_SRC).tar.gz
COMPONENT_PROJECT_URL ?=	https://hackage.haskell.org/package/$(COMPONENT_NAME)
COMPONENT_ARCHIVE_URL ?=	https://hackage.haskell.org/package/$(COMPONENT_SRC)/$(COMPONENT_ARCHIVE)
