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
# Copyright 2012-2013, EveryCity Ltd. All rights reserved.
# Copyright 2019 Alexander Pyhalov
# Copyright 2019 Michal Nowak
# Copyright 2021 Gary Mills
# Copyright 2022 Marco van Wieringen
# Copyright 2023 Andreas Wacknitz
#

USE_PARALLEL_BUILD= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		postgresql
COMPONENT_VERSION_MAJOR=	19
COMPONENT_VERSION=	$(COMPONENT_VERSION_MAJOR).0
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.bz2
COMPONENT_ARCHIVE_HASH=	sha256:a89fd70efbad6a08c7dbed8d4872e3af30170d9e5ca9dc7906523be95b4e692d
COMPONENT_ARCHIVE_URL=	https://ftp.postgresql.org/pub/source/v$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_PROJECT_URL=	https://www.postgresql.org
COMPONENT_FMRI=			database/postgres-$(COMPONENT_VERSION_MAJOR)
COMPONENT_CLASSIFICATION=	System/Databases
COMPONENT_LICENSE=		Postgresql
COMPONENT_LICENSE_FILE=	COPYRIGHT

include $(WS_MAKE_RULES)/common.mk

# gcc 14 complains about incompatible pointer types
CFLAGS += -Wno-error=incompatible-pointer-types

# Missing files in build dir for configure without this.
COMPONENT_PRE_CONFIGURE_ACTION=	( $(CLONEY) $(SOURCE_DIR) $(@D) )

CONFIGURE_SCRIPT= $(@D)/configure

CONFIGURE_OPTIONS = --prefix=/usr/postgres/$(COMPONENT_VERSION_MAJOR)
CONFIGURE_OPTIONS += --exec-prefix=/usr/postgres/$(COMPONENT_VERSION_MAJOR)
CONFIGURE_OPTIONS += --datadir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/share
CONFIGURE_OPTIONS += --sysconfdir=/etc/postgres/$(COMPONENT_VERSION_MAJOR)
CONFIGURE_OPTIONS += --mandir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/man
CONFIGURE_OPTIONS += --includedir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/include
CONFIGURE_OPTIONS += --sharedstatedir=/var/postgres/$(COMPONENT_VERSION_MAJOR)
CONFIGURE_OPTIONS += --localstatedir=/var/postgres/$(COMPONENT_VERSION_MAJOR)
CONFIGURE_OPTIONS += --localedir=/usr/share/locale
CONFIGURE_OPTIONS += --docdir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/doc
CONFIGURE_OPTIONS += --htmldir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/doc
CONFIGURE_OPTIONS += --enable-nls
CONFIGURE_OPTIONS += --with-system-tzdata=/usr/share/lib/zoneinfo
CONFIGURE_OPTIONS += --with-tcl
CONFIGURE_OPTIONS += --with-python
CONFIGURE_OPTIONS += --with-pam
CONFIGURE_OPTIONS += --with-ssl=openssl
CONFIGURE_OPTIONS += --with-libedit-preferred
CONFIGURE_OPTIONS += --with-libxml
CONFIGURE_OPTIONS += --with-libxslt
CONFIGURE_OPTIONS += --with-lz4
# We don't have gss_store_cred_into() which is part of heimdal since 2018:
#CONFIGURE_OPTIONS += --with-gssapi
CONFIGURE_OPTIONS += --enable-thread-safety
CONFIGURE_OPTIONS += --enable-dtrace
CONFIGURE_OPTIONS += --enable-integer-datetimes
CONFIGURE_OPTIONS += --with-includes=/usr/include
CONFIGURE_OPTIONS += --with-tclconfig=/usr/lib
CONFIGURE_OPTIONS += --with-perl
CONFIGURE_OPTIONS += --with-uuid=e2fs
CONFIGURE_OPTIONS += --bindir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/bin
CONFIGURE_OPTIONS += --libexecdir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/bin
CONFIGURE_OPTIONS += --sbindir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/bin
CONFIGURE_OPTIONS += --libdir=/usr/postgres/$(COMPONENT_VERSION_MAJOR)/lib/$(MACH64)
CONFIGURE_OPTIONS += LDFLAGS=-L$(OPENSSL_PREFIX)/lib/$(MACH64)
CONFIGURE_OPTIONS += CPPFLAGS=-I$(OPENSSL_PREFIX)/include

CONFIGURE_ENV += PYTHON=$(PYTHON)
CONFIGURE_ENV += PERL=$(PERL)
CONFIGURE_ENV += MSGFMT=/usr/gnu/bin/msgfmt

COMPONENT_BUILD_ENV += MAKELEVEL=0
COMPONENT_BUILD_ENV += PATH=$(PATH)
COMPONENT_INSTALL_ENV += PATH=$(PATH)

COMPONENT_BUILD_TARGETS = world
COMPONENT_INSTALL_TARGETS = install-world

COMPONENT_POST_INSTALL_ACTION= cd $(BUILD_DIR_$(BITS))/src/test/regress; env $(COMPONENT_INSTALL_ENV) gmake $(COMPONENT_INSTALL_ARGS) install-lib install-tests;

ENV=/usr/bin/env -i

COMPONENT_TEST_ENV += PATH=$(PATH)

COMPONENT_TEST_TRANSFORMS= \
	'-n ' \
	'-e "s:[ \t]*[0-9]* ms::"' \
	'-e "/ok/p"' \
	'-e "/FAIL/p"' \
	'-e "/failed/p"'

# Auto-generated dependencies
REQUIRED_PACKAGES += $(ICU_LIBRARY_PKG)
REQUIRED_PACKAGES += $(OPENSSL_PKG)
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += database/postgres-common
REQUIRED_PACKAGES += developer/icu
REQUIRED_PACKAGES += library/libedit
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += library/libxslt
REQUIRED_PACKAGES += library/lz4
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += runtime/tcl-8
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES.perl += runtime/perl
REQUIRED_PACKAGES.python += runtime/python
