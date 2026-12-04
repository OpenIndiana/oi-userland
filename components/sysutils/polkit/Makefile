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

BUILD_STYLE=		meson

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		polkit
COMPONENT_VERSION=	128
COMPONENT_PROJECT_URL=	https://github.com/polkit-org/polkit
COMPONENT_SUMMARY=	polkit authorization toolkit
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:6edb06bf1448e49e428f9597a97af6a05d62146dd0b58f86eeaebcee3f5ecfaa
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/refs/tags/$(COMPONENT_VERSION).tar.gz
COMPONENT_FMRI=		system/library/polkit
COMPONENT_CLASSIFICATION=	System/Administration and Configuration
COMPONENT_LICENSE=	LGPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

# test/wrapper.py runs every test inside a Linux user and mount namespace
# with its own /etc/passwd and /etc/group bind-mounted over /etc.  Without
# namespaces it skips all tests (exit 77), or with
# ALLOW_SYSTEM_DESTRUCTIVE_TESTS=1 copies those files over the build host's
# /etc.  Neither gives a usable test run on illumos.
TEST_TARGET=		$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# POSIX getpwuid_r(), setnetgrent()
CFLAGS +=		-D_POSIX_PTHREAD_SEMANTICS -D__EXTENSIONS__

CONFIGURE_OPTIONS +=	-Dsession_tracking=ConsoleKit
CONFIGURE_OPTIONS +=	-Dpolkitd_user=polkitd
CONFIGURE_OPTIONS +=	-Dpolkitd_uid=56
CONFIGURE_OPTIONS +=	-Dman=true

# meson.build installs the systemd units, sysusers.d and tmpfiles.d files
# unconditionally (there is no option to turn them off) and the pam.d file
# for -Dauthfw=pam; illumos uses SMF, the package's user and dir actions,
# and /etc/pam.conf instead.
COMPONENT_POST_INSTALL_ACTION += \
	$(RM) -r $(PROTOUSRLIBDIR)/systemd $(PROTOUSRLIBDIR)/sysusers.d \
	    $(PROTOUSRLIBDIR)/tmpfiles.d $(PROTOUSRLIBDIR)/pam.d ;

COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -D $(COMPONENT_DIR)/files/polkit.xml \
	    $(PROTOLIBDIR)/svc/manifest/system/polkit.xml ; \
	$(INSTALL) -D $(COMPONENT_DIR)/files/svc-polkit \
	    $(PROTOLIBDIR)/svc/method/svc-polkit ;

# man pages
REQUIRED_PACKAGES += data/docbook/xsl
REQUIRED_PACKAGES += library/libxslt

# Auto-generated dependencies
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += library/duktape
REQUIRED_PACKAGES += library/expat
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/dbus
