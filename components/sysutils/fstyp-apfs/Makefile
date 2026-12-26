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

# libfstyp module for APFS (src/fstyp-apfs.c), installed as
# /usr/lib/fs/apfs/fstyp.so.1.  libfstyp, which fstyp(8) and HAL's
# hald-probe-volume use, then identifies APFS containers as type "apfs",
# with the first volume's name as label, and HAL mounts them with
# `mount -F apfs`, the read-only apfs-fuse back end that
# system/file-system/apfs-fuse ships.  32-bit, like fstyp(8),
# hald-probe-volume and the illumos modules (pcfs, hsfs, udfs).

BUILD_BITS=		32
BUILD_STYLE=		justmake

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		fstyp-apfs
COMPONENT_VERSION=	1.0
COMPONENT_SUMMARY=	libfstyp module for APFS (lets HAL identify APFS volumes)
COMPONENT_SRC=		src
COMPONENT_PROJECT_URL=	https://github.com/OpenIndiana/oi-userland/tree/oi/hipster/components/sysutils/fstyp-apfs
COMPONENT_FMRI=		system/file-system/fstyp-apfs
COMPONENT_CLASSIFICATION=	System/File System
COMPONENT_LICENSE=	CDDL-1.0
COMPONENT_LICENSE_FILE=	$(COMPONENT_NAME).license

# own code without a test suite
TEST_TARGET=	$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# the source is kept in the repository (src/), so prep only leaves its
# marker there; remove it with the build
CLEAN_PATHS +=	$(SOURCE_DIR)/.prep

COMPONENT_BUILD_ENV +=	CC="$(CC)"
COMPONENT_BUILD_ENV +=	CFLAGS="$(CFLAGS)"
COMPONENT_BUILD_ENV +=	LDFLAGS="$(LDFLAGS)"
COMPONENT_BUILD_ARGS +=	VPATH=$(SOURCE_DIR) -f $(SOURCE_DIR)/Makefile

COMPONENT_INSTALL_ENV +=	INSTALL="$(INSTALL)"
COMPONENT_INSTALL_ENV +=	DESTDIR=$(PROTO_DIR)
COMPONENT_INSTALL_ARGS +=	VPATH=$(SOURCE_DIR) -f $(SOURCE_DIR)/Makefile

# an identified APFS volume is only useful with the mount back end
REQUIRED_PACKAGES += system/file-system/apfs-fuse

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
