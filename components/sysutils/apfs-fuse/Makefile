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
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		apfs-fuse
# upstream has no releases or tags; this is the newest commit of the master
# branch (2023-03-12)
COMPONENT_COMMIT=	66b86bd525e8cb90f9012543be89b1f092b75cf3
COMPONENT_VERSION=	0.0.20230312
COMPONENT_SUMMARY=	Read-only FUSE driver for APFS (Apple File System)
COMPONENT_PROJECT_URL=	https://github.com/sgan81/apfs-fuse
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_COMMIT)
COMPONENT_ARCHIVE=	$(COMPONENT_NAME)-$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/$(COMPONENT_COMMIT).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:e78e71e87d8ba182822ec34233189141b8816c9a3f700c9a22f6dc1480afee51
COMPONENT_FMRI=		system/file-system/apfs-fuse
COMPONENT_CLASSIFICATION=	System/File System
COMPONENT_LICENSE=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE=	LICENSE

# upstream has no test suite
TEST_TARGET=	$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# OI has FUSE 2 (library/libfuse 2.7); lzfse comes from library/lzfse
CMAKE_OPTIONS += -DUSE_FUSE3=OFF
CMAKE_OPTIONS += -DUSE_SYSTEM_LZFSE=ON
CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release
# CMakeLists.txt asks for cmake 3.0; CMake 4 needs an explicit policy floor
CMAKE_OPTIONS += -DCMAKE_POLICY_VERSION_MINIMUM=3.5

# mount(8) back end (files/mount-apfs.sh), so that `mount -F apfs` and with
# it HAL (rmvolmgr, the desktop) mount APFS volumes, read-only, like ntfs-3g
# volumes; system/file-system/fstyp-apfs lets libfstyp identify them.
COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -D -m 0555 $(COMPONENT_DIR)/files/mount-apfs.sh \
	    $(PROTO_DIR)/usr/lib/fs/apfs/mount ;

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += compress/bzip2
REQUIRED_PACKAGES += library/libfuse
REQUIRED_PACKAGES += library/lzfse
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
