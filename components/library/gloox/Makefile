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

USE_PARALLEL_BUILD=	yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		gloox
COMPONENT_VERSION=	1.0.28
COMPONENT_SUMMARY=	gloox - XMPP (Jabber) client library
COMPONENT_DESCRIPTION=	gloox is a portable C++ library for XMPP (Jabber) clients and components, with TLS (GnuTLS), compression and many XEP extensions.
COMPONENT_PROJECT_URL=	https://camaya.net/gloox/
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.bz2
COMPONENT_ARCHIVE_HASH=	\
	sha256:591bd12c249ede0b50a1ef6b99ac0de8ef9c1ba4fd2e186f97a740215cc5966c
COMPONENT_ARCHIVE_URL=	https://camaya.net/download/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		library/gloox
COMPONENT_CLASSIFICATION=	System/Libraries
COMPONENT_LICENSE=	GPL-3.0-only WITH OpenSSL-exception
COMPONENT_LICENSE_FILE=	LICENSE

include $(WS_MAKE_RULES)/common.mk

# patches/02-gethostbyname-libnsl.patch changes configure.ac
COMPONENT_PREP_ACTION +=	(cd $(@D) && $(ENV) PATH="$(PATH)" autoreconf -fiv)

# libidn installs its headers in /usr/include/idn (see libidn.pc).
CPPFLAGS +=		-I$(USRINCDIR)/idn
CONFIGURE_ENV +=	CPPFLAGS="$(CPPFLAGS)"

CONFIGURE_OPTIONS +=	--disable-static
# The tests are built by default; ask for them anyway, "gmake test" needs
# them whatever the upstream default becomes.
CONFIGURE_OPTIONS +=	--with-tests
CONFIGURE_OPTIONS +=	--without-examples

# The default test target, "check", recurses into src/ and runs every test
# program three times; the top level "test" target runs each one once.
COMPONENT_TEST_TARGETS =	test
# There is no overall summary: each test program prints one result line
# ("<name>: OK" or "<name>: <n> test(s) failed"); keep those.  A failing
# check also prints "test '<check>' failed": keep that too, so a failure
# names the check.
COMPONENT_TEST_TRANSFORMS += \
	'-n' \
	'-e "/: OK$$/p"' \
	'-e "/test(s) failed$$/p"' \
	'-e "/^test .* failed$$/p"'

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += library/gnutls-3
REQUIRED_PACKAGES += library/libidn
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
