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
# Copyright 2023 OmniOS Community Edition (OmniOSce) Association.
# Copyright 2024-2026 Jim Klimov.
#

USE_PARALLEL_BUILD=	yes

include ../../../make-rules/shared-macros.mk

PATH= $(PATH.gnu)

COMPONENT_NAME=		qemu
COMPONENT_VERSION=	11.1.3
COMPONENT_REVISION=	1
COMPONENT_SUMMARY=	\
		A generic and open source machine emulator and virtualizer
COMPONENT_PROJECT_URL=	https://www.qemu.org/
COMPONENT_FMRI=		system/qemu
COMPONENT_CLASSIFICATION= System/Virtualization
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH=	sha256:5a8289c7940dc77d3873c81a6c29ba3afe1446fc9d36e77fa1658cdbecb84b22
COMPONENT_ARCHIVE_URL=	https://download.qemu.org/$(COMPONENT_ARCHIVE)
COMPONENT_LICENSE= 	GPLv2
COMPONENT_LICENSE_FILE=	COPYING

TEST_TARGET=		$(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk
include $(WS_MAKE_RULES)/ninja.mk

COMPONENT_POST_INSTALL_ACTION = \
( find $(PROTOUSRBINDIR) -name 'qemu-system-*' -type f -exec strip {} + )
COMPONENT_INSTALL_ARGS=

CPPFLAGS	+= $(JPEG_CPPFLAGS)
CFLAGS		+= $(JPEG_CFLAGS)
LDFLAGS		+= $(JPEG_LDFLAGS)
LDFLAGS		+= -lumem

# POSIX sigwait(2) plus strnlen visibility
CFLAGS		+= -D__EXTENSIONS__=1

CONFIGURE_OPTIONS += --enable-docs

# ../../qemu-10.1.0/chardev/char-zconsole.c:64:23: error: initialization of 'void (*)(ObjectClass *, const void *)' from incompatible pointer type 'void (*)(ObjectClass *, void *)' [-Wincompatible-pointer-types]
CFLAGS += -Wno-error=incompatible-pointer-types

# Build dependencies
REQUIRED_PACKAGES += library/libtasn1
REQUIRED_PACKAGES.python += library/python/sphinx-rtd-theme

# Auto-generated dependencies
REQUIRED_PACKAGES += $(JPEG_IMPLEM_PKG)
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += compress/bzip2
REQUIRED_PACKAGES += compress/zstd
REQUIRED_PACKAGES += image/library/libpng16
REQUIRED_PACKAGES += image/library/sdl2-image
REQUIRED_PACKAGES += library/accessibility/brltty
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/vte-291
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/gnutls-3
REQUIRED_PACKAGES += library/graphics/pixman
REQUIRED_PACKAGES += library/libnfs
REQUIRED_PACKAGES += library/libusb-1
REQUIRED_PACKAGES += library/lzo
REQUIRED_PACKAGES += library/network/libslirp
REQUIRED_PACKAGES += library/sdl2
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += system/qemu/kvm
REQUIRED_PACKAGES += web/curl
REQUIRED_PACKAGES += x11/library/libepoxy
REQUIRED_PACKAGES += x11/library/libx11
REQUIRED_PACKAGES += x11/library/mesa
