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
# Copyright (c) 2011, 2012, Oracle and/or its affiliates. All rights reserved.
# Copyright 2022 Friedrich Kink
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=			neon
COMPONENT_VERSION=		0.37.1
COMPONENT_SUMMARY=		Neon is a HTTP and WebDAV client library with a C interface
COMPONENT_PROJECT_URL=	https://notroj.github.io/$(COMPONENT_NAME)
COMPONENT_SRC= 			$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE= 		$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=		sha256:a99b7262525a454d1065cf76dd17240fd808dfc4ef15636990ff83a5d0d9e740
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=			library/neon
COMPONENT_CLASSIFICATION= System/Libraries
COMPONENT_LICENSE=		LGPL-2.0-only AND GPL-2.0-only

include $(WS_MAKE_RULES)/common.mk

# helper target
update-license-file: patch
	( \
		$(GSED) -n -e '/licensed/,$$p' $(SOURCE_DIR)/README.md ; \
		printf '\n\n--- src/COPYING.LIB -------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/src/COPYING.LIB ; \
		printf '\n\n--- test/COPYING ----------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/test/COPYING \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# Testing needs GNU date
PATH = $(PATH.gnu)

# https://github.com/notroj/neon/issues/256
CLONEY_MODE =

CONFIGURE_OPTIONS += --enable-shared
CONFIGURE_OPTIONS += --disable-static
CONFIGURE_OPTIONS += --enable-webdav
CONFIGURE_OPTIONS += --enable-threadsafe-ssl=posix
CONFIGURE_OPTIONS += --enable-nls
CONFIGURE_OPTIONS += --disable-warnings
CONFIGURE_OPTIONS += --disable-ld-version-script
CONFIGURE_OPTIONS += --with-zlib
CONFIGURE_OPTIONS += --with-ssl=openssl
CONFIGURE_OPTIONS += --with-libproxy
CONFIGURE_OPTIONS += --with-gssapi
CONFIGURE_OPTIONS += --with-libxml2
CONFIGURE_OPTIONS += --with-expat
CONFIGURE_OPTIONS += --with-pic

# We want verbose test results
COMPONENT_TEST_ENV += TEST_QUIET=0

# Normalize test results
COMPONENT_TEST_TRANSFORMS += -n
COMPONENT_TEST_TRANSFORMS += "-e 's/^.*\\\r[0-9\. ]\{3\}\([^\\\r]*\)$$/   \1/'"
COMPONENT_TEST_TRANSFORMS += "-e '/^->/,/^<-/p'"

# Auto-generated dependencies
REQUIRED_PACKAGES += $(OPENSSL_PKG)
REQUIRED_PACKAGES += library/expat
REQUIRED_PACKAGES += library/libproxy
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/security/gss
