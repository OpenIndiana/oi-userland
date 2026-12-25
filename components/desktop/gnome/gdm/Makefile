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

include ../../../../make-rules/shared-macros.mk

# gdm 46 and newer need libsystemd or libelogind and logind; 45 is the last
# release that the ConsoleKit patch (patches/02) can carry, and it matches
# gnome-session 45 and gnome-shell 45.  45.0.1 is the last 45 release.
COMPONENT_NAME=		gdm
HUMAN_VERSION=		45.0.1
# the tarball is in sources/gdm/45/, not in sources/gdm/45.0/
COMPONENT_VERSION_MAJOR=	$(firstword $(subst ., ,$(HUMAN_VERSION)))
COMPONENT_SUMMARY=	GNOME Display Manager (GDM)
COMPONENT_ARCHIVE_HASH=	\
	sha256:6572578c05e3c6569d6ed269f7de2aaf3a035657654586d8243907bb7a6ffa85
COMPONENT_FMRI=		system/display-manager/gdm
COMPONENT_CLASSIFICATION=	Desktop (GNOME)/Sessions
# the help is under the GFDL (docs/C/legal.xml)
COMPONENT_LICENSE=	GPL-2.0-or-later AND GFDL-1.1-or-later
COMPONENT_LICENSE_FILE=	$(COMPONENT_NAME).license

# libgdm is a package of its own: gnome-shell needs it, but not the display
# manager, which cannot be installed together with gdm-2
COMPONENT_FMRI.libgdm=	library/gnome/libgdm
COMPONENT_SUMMARY.libgdm=	GDM client library
COMPONENT_CLASSIFICATION.libgdm=	Desktop (GNOME)/Libraries
COMPONENT_LICENSE.libgdm=	GPL-2.0-or-later
COMPONENT_LICENSE_FILE.libgdm=	COPYING

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# helper target
update-license-file: patch
	( \
		$(CAT) $(SOURCE_DIR)/COPYING ; \
		printf '\n\n--- docs/C/legal.xml ------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/docs/C/legal.xml \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# the unit tests in tests/ are built only when check is found
TEST_REQUIRED_PACKAGES +=	developer/check

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

# XDMCP over IPv6 too
CONFIGURE_OPTIONS +=	-Dipv6=true
# the Xsession script that starts X11 sessions
CONFIGURE_OPTIONS +=	-Dgdm-xsession=true
CONFIGURE_OPTIONS +=	-Dsystemdsystemunitdir=no
CONFIGURE_OPTIONS +=	-Dsystemduserunitdir=no
CONFIGURE_OPTIONS +=	-Dsystemd-journal=false
# mutter is built without Wayland
CONFIGURE_OPTIONS +=	-Dwayland-support=false
# PATH= in /etc/default/login takes precedence (patches/04)
CONFIGURE_OPTIONS +=	-Ddefault-path='$(USRBINDIR):$(USRSBINDIR)'
# patches/07 puts each display's Xauthority into a private directory in /tmp
CONFIGURE_OPTIONS +=	-Dxauth-dir=/tmp
# VT 1 is the system console on illumos
CONFIGURE_OPTIONS +=	-Dinitial-vt=7

COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -D -m 0444 $(COMPONENT_DIR)/files/gdm.xml \
	    $(PROTOLIBDIR)/svc/manifest/application/graphical-login/gdm.xml ; \
	$(INSTALL) -D -m 0555 $(COMPONENT_DIR)/files/svc-gdm \
	    $(PROTOLIBDIR)/svc/method/svc-gdm ;

# gnome-shell is built against libgdm from here, and gdm runs gnome-shell as
# its login screen
BOOTSTRAP_SKIP_REQUIRED_PACKAGES += gnome/gnome-shell

# the translated help
REQUIRED_PACKAGES += text/itstool

# Auto-generated dependencies
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/xdg/libcanberra
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/xdg/consolekit
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/accountsservice
REQUIRED_PACKAGES += system/library/dbus
REQUIRED_PACKAGES += system/library/fontconfig
REQUIRED_PACKAGES += x11/library/libx11
REQUIRED_PACKAGES += x11/library/libxau
REQUIRED_PACKAGES += x11/library/libxcb
REQUIRED_PACKAGES += x11/library/libxdmcp
