#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL)". You may
# only use this file in accordance with the terms of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source. A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2026 Andreas Wacknitz
#

USE_PARALLEL_BUILD= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=			node
COMPONENT_MAJOR_VERSION=	26
COMPONENT_VERSION=		$(COMPONENT_MAJOR_VERSION).13.1
COMPONENT_SUMMARY=		Evented I/O for V8 JavaScript version $(COMPONENT_MAJOR_VERSION).
COMPONENT_PROJECT_URL=	https://nodejs.org
COMPONENT_SRC=			$(COMPONENT_NAME)-v$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=		$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH=	sha256:a7f6204ff63b6a2cd274d48903285abb86ed53a99070e532d4c2fd787457d9e6
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/dist/v$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_CLASSIFICATION=	Development/Other Languages
COMPONENT_FMRI=			runtime/nodejs-$(COMPONENT_MAJOR_VERSION)
COMPONENT_LICENSE=		BSD-like, MIT, Apache
COMPONENT_LICENSE_FILE=	LICENSE

TEST_TARGET= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

PATH= $(PATH.gnu)

COMPONENT_PRE_CONFIGURE_ACTION= ( CLONEY_MODE=hardlink $(CLONEY) $(SOURCE_DIR) $(@D) )

CONFIGURE_SCRIPT= $(@D)/configure

CONFIGURE_OPTIONS  = --prefix=/usr/node/$(COMPONENT_MAJOR_VERSION)
CONFIGURE_OPTIONS += --dest-cpu=x64

# Manually added build-dependencies
PYTHON_REQUIRED_PACKAGES += runtime/python

# -z ignore drops the non-alloc .rustc metadata section from the proc-macro .so
# files that cargo builds for node 26, so rustc rejects the crates
# (error[E0786]: found invalid metadata files for crate 'serde_derive').
# See https://www.illumos.org/issues/15767 and make-rules/cargo-vendor.mk
LD_Z_IGNORE=

# libnode_crates.a carries compiler_builtins objects that define the same helper
# symbols as gcc libgcc.a (__addvsi3, __ffsti2, __popcountdi2, ...), and rust std
# needs the illumos socket wrappers (__xnet_getaddrinfo, accept4, ...) that a plain
# archive cannot carry.  Let the first definition win and link libxnet/libsocket.
LD_OPTIONS += -z muldefs
LD_OPTIONS += -lxnet -lsocket

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
