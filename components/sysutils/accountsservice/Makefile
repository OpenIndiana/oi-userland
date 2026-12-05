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
USE_DEFAULT_TEST_TRANSFORMS=	yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		accountsservice
COMPONENT_VERSION=	26.27.3
COMPONENT_PROJECT_URL=	https://www.freedesktop.org/wiki/Software/AccountsService/
COMPONENT_SUMMARY=	AccountsService - D-Bus interface for user account query and manipulation
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:11de07bcd499c2277f78a6fc830d1437654f3397cc7bbed19c28b3818435ba38
# upstream publishes no release tarballs, only the GitLab tag archives
COMPONENT_ARCHIVE_URL=	https://gitlab.freedesktop.org/$(COMPONENT_NAME)/$(COMPONENT_NAME)/-/archive/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		system/library/accountsservice
COMPONENT_CLASSIFICATION=	System/Administration and Configuration
COMPONENT_LICENSE=	GPL-3.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

# The tests preload mocklibc, a meson wrap (subprojects/mocklibc.wrap).
# Builds do not download, so both wrap files go into meson's package cache
# (see COMPONENT_PREP_ACTION); they are not unpacked here.
COMPONENT_ARCHIVE_1=	mocklibc-1.0.tar.gz
COMPONENT_ARCHIVE_HASH_1=	\
	sha256:b2236a6af1028414783e9734a46ea051916ec226479d6a55a3bb823bff68f120
COMPONENT_ARCHIVE_URL_1=	https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/mocklibc/$(COMPONENT_ARCHIVE_1)
COMPONENT_ARCHIVE_2=	mocklibc-1.0-2-wrap.zip
COMPONENT_ARCHIVE_HASH_2=	\
	sha256:0280f96a2eeb3c023e5acf4e00cef03d362868218d4a85347ea45137c0ef6c56
COMPONENT_ARCHIVE_URL_2=	https://wrapdb.mesonbuild.com/v1/projects/mocklibc/1.0/2/get_zip

include $(WS_MAKE_RULES)/common.mk

TEST_REQUIRED_PACKAGES.python += library/python/pygobject
TEST_REQUIRED_PACKAGES.python += library/python/python-dbusmock

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# illumos has neither systemd-logind nor elogind; with
# patches/01-restore-consolekit.patch sessions are tracked by ConsoleKit
CONFIGURE_OPTIONS +=	-Dsystemd=false
CONFIGURE_OPTIONS +=	-Delogind=false
CONFIGURE_OPTIONS +=	-Dsystemdsystemunitdir=no
# illumos' <utmpx.h> has neither WTMPX_FILENAME nor _PATH_WTMPX, which
# meson.build looks for
CONFIGURE_OPTIONS +=	-Dwtmpfile=/var/adm/wtmpx
# uids below 100 are system accounts on illumos
CONFIGURE_OPTIONS +=	-Dminimum_uid=100
# illumos has no wheel group; sysadmin (gid 14) is the group for system
# administrators, so its members are shown as administrators
CONFIGURE_OPTIONS +=	-Dadmin_group=sysadmin

COMPONENT_PREP_ACTION += \
	$(MKDIR) $(SOURCE_DIR)/subprojects/packagecache ; \
	$(CP) $(USERLAND_ARCHIVES)$(COMPONENT_ARCHIVE_1) \
	    $(USERLAND_ARCHIVES)$(COMPONENT_ARCHIVE_2) \
	    $(SOURCE_DIR)/subprojects/packagecache ;

COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -D $(COMPONENT_DIR)/files/accountsservice.xml \
	    $(PROTOLIBDIR)/svc/manifest/system/accountsservice.xml ; \
	$(INSTALL) -D $(COMPONENT_DIR)/files/svc-accountsservice \
	    $(PROTOLIBDIR)/svc/method/svc-accountsservice ;

# Auto-generated dependencies
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/json-c
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/dbus
REQUIRED_PACKAGES += system/library/polkit
