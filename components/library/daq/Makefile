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
# Copyright (c) 2013, Oracle and/or its affiliates. All rights reserved.
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         daq
COMPONENT_VERSION=      3.0.29
COMPONENT_SUMMARY=      Snort data acquisition library for packet I/O
COMPONENT_PROJECT_URL=  https://github.com/snort3/libdaq
COMPONENT_SRC=          libdaq-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH= sha256:136deba78d195163687eb71a6dc81b725c27fde7765b7ef70eb741c371e887a8
COMPONENT_ARCHIVE_URL=  $(COMPONENT_PROJECT_URL)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_FMRI=         system/library/libdaq
COMPONENT_CLASSIFICATION=System/Libraries
COMPONENT_LICENSE=      GPLv2
COMPONENT_LICENSE_FILE=	COPYING

TEST_TARGET= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

# The GitHub tag archive carries configure.ac only, so generate configure.
COMPONENT_PREP_ACTION = (cd $(@D) && autoreconf -f -i)

CONFIGURE_OPTIONS += --enable-static=no

# The bundled fst module uses s6_addr16/s6_addr32, which illumos' <netinet/in.h>
# defines only inside #ifdef _KERNEL, so it cannot be built in userland here.
# It is not needed by snort, and the previous DAQ package did not ship it either.
CONFIGURE_OPTIONS += --disable-fst-module

ASLR_MODE= $(ASLR_ENABLE)

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/libpcap
