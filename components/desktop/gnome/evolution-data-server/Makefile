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
USE_DEFAULT_TEST_TRANSFORMS=	yes

include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		evolution-data-server
HUMAN_VERSION=		3.62.2
COMPONENT_SUMMARY=	Evolution Data Server - address book and calendar backends
COMPONENT_ARCHIVE_HASH=	\
	sha256:7872fc206b682e8fd8899bb251ad8790704f7b84f3bade48700051333573253d
COMPONENT_FMRI=		library/desktop/evolution-data-server
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Libraries
COMPONENT_LICENSE=	LGPL-2.0-or-later
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# the autostart entry of evolution-alarm-notify belongs in /etc/xdg, not /usr/etc
CMAKE_OPTIONS +=	-DSYSCONF_INSTALL_DIR=$(ETCDIR)
# no systemd user units; the services are started by D-Bus activation
CMAKE_OPTIONS +=	-DWITH_SYSTEMDUSERUNITDIR=OFF
# GNOME Online Accounts is not packaged for OpenIndiana
CMAKE_OPTIONS +=	-DENABLE_GOA=OFF
# cmake/modules/FindKRB5.cmake does not find illumos' Kerberos: its Sun check
# includes <krb5/krb5.h>, but illumos has /usr/include/kerberosv5/krb5.h.
# Kerberos is only used for GSSAPI logins to mail servers.
CMAKE_OPTIONS +=	-DWITH_KRB5=OFF
# cmake/modules/FindLDAP.cmake looks for ldap.h only in <prefix>/include, where
# it finds illumos' own LDAP header instead of OpenLDAP's in
# /usr/include/openldap.  LDAP is only used for LDAP address books.
CMAKE_OPTIONS +=	-DWITH_OPENLDAP=OFF

# illumos declares the POSIX iconv() prototype only with _XPG6
CFLAGS +=	$(XPG6MODE)
# CMake hands the compiler absolute file names, so __FILE__ (in g_assert()
# and other GLib messages) would put the build directory into the delivered
# binaries; record them relative to the component directory instead
CFLAGS +=	-ffile-prefix-map=$(COMPONENT_DIR)/=
CXXFLAGS +=	-ffile-prefix-map=$(COMPONENT_DIR)/=
# getaddrinfo() is in libsocket on illumos; the CMake check for it and the
# libraries that use it do not link libsocket
LDFLAGS +=	-lsocket

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += $(ICU_LIBRARY_PKG)
REQUIRED_PACKAGES += database/berkeleydb-5
REQUIRED_PACKAGES += database/sqlite-3
REQUIRED_PACKAGES += developer/icu
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/gtk4
REQUIRED_PACKAGES += library/desktop/json-glib
REQUIRED_PACKAGES += library/desktop/libgweather
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/desktop/webkitgtk2
REQUIRED_PACKAGES += library/desktop/webkitgtk2-60
REQUIRED_PACKAGES += library/desktop/xdg/libcanberra
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/libical
REQUIRED_PACKAGES += library/libsecret
REQUIRED_PACKAGES += library/libsoup3
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += library/nspr
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += runtime/perl
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/mozilla-nss
