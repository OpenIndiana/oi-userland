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

#
# Copyright (c) 2010, 2012, Oracle and/or its affiliates. All rights reserved.
# Copyright 2017, Aurelien Larcher.
# Copyright 2021, Andreas Wacknitz
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		gnuplot
COMPONENT_VERSION=	6.0.6
COMPONENT_SUMMARY=	gnuplot - plotting utility
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_PROJECT_URL=  http://www.gnuplot.info/
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:9d39d8499c9533550144092375aac45ba8bf0c18c9cee50897fe411b6d93004e
COMPONENT_ARCHIVE_URL=	https://sourceforge.net/projects/$(COMPONENT_NAME)/files/$(COMPONENT_NAME)/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)/download
COMPONENT_FMRI=	image/gnuplot
COMPONENT_CLASSIFICATION=	Applications/Graphics and Imaging
COMPONENT_LICENSE=	gnuplot License
COMPONENT_ANITYA_ID=		1216

COMPONENT_BUILD_TARGETS= all info

include $(WS_MAKE_RULES)/common.mk

COMPONENT_PREP_ACTION= ( cd $(@D) && autoreconf -fiv )

COMPONENT_BUILD_TARGETS= all info

CPPFLAGS += -I/usr/include/gd2

# needed for SUSv3 support for iconv
CFLAGS += $(XPG6MODE)

CONFIGURE_ENV += CPPFLAGS="$(CPPFLAGS)"

PATH= $(PATH.gnu):$(QT6_BINDIR)
PKG_CONFIG_PATH= $(PKG_CONFIG_PATH.$(BITS)):$(QT6_PKG_CONFIG_PATH)
LD_OPTIONS += -L$(QT6_LIBDIR) -R$(QT6_LIBDIR)

CONFIGURE_OPTIONS  += --infodir=$(CONFIGURE_INFODIR)
CONFIGURE_OPTIONS  += --x-libraries=$(CONFIGURE_LIBDIR.64)
CONFIGURE_OPTIONS  += --without-libcerf
CONFIGURE_OPTIONS  += --with-qt=qt6
CONFIGURE_OPTIONS  += --enable-year2038
CONFIGURE_OPTIONS  += CFLAGS="$(CFLAGS)"
CONFIGURE_OPTIONS  += CXXFLAGS="$(CXXFLAGS)"

# We want to deploy the demo files
DEMODEST= $(PROTO_DIR)/usr/demo/gnuplot
# Copy collected demo files into its destination folder.
COMPONENT_POST_INSTALL_ACTION += ( \
	$(MKDIR) $(DEMODEST); \
	$(CP) -rf $(SOURCE_DIR)/demo/* $(DEMODEST); \
	$(CP) -rf $(BUILD_DIR_64)/demo/* $(DEMODEST); \
	$(CP) -f $(COMPONENT_DIR)/files/rundemo $(COMPONENT_DIR)/files/runtcldemo $(DEMODEST)/ \
);

COMPONENT_POST_INSTALL_ACTION += ( \
	$(MKDIR) $(PROTOUSRSHAREDIR)/info ; \
	$(CP) -r $(BUILD_DIR_64)/docs/gnuplot.info $(PROTOUSRSHAREDIR)/info/ \
);

# Testing needs an X server.  Use display :99 rather than :0 because :0 might
# already served by an ordinary X server.
TEST_X_DISPLAY = :99
TEST_REQUIRED_PACKAGES += x11/server/xvfb
COMPONENT_PRE_TEST_ACTION += /usr/bin/Xvfb $(TEST_X_DISPLAY) >/dev/null 2>&1 &
COMPONENT_TEST_ENV += DISPLAY=$(TEST_X_DISPLAY)
COMPONENT_POST_TEST_ACTION += /usr/bin/pkill -x Xvfb ;
COMPONENT_TEST_ENV += QT_DEBUG_PLUGINS=1
COMPONENT_TEST_ENV += QT_QPA_PLATFORM=offscreen
# Testing needs the XDG_CACHE_HOME environment variable pointing to a writable
# directory (the directory does not need to exist) because otherwise Fontconfig
# complains it is unable to find writable cache directories.
COMPONENT_PRE_TEST_ACTION += $(RM) -r $(@D)/.xdg_cache_home
COMPONENT_TEST_ENV += XDG_CACHE_HOME="$(@D)/.xdg_cache_home"

COMPONENT_TEST_TRANSFORMS += \
	'-e "/This plugin does not support raise/d" ' \
	'-e "/Hit return to continue/d" ' \
	'-e "/Hit enter to continue/d" ' \
	'-e "/^<cr> to continue/d" ' \
	'-e "/^[0-9][0-9]-[0-9][0-9]-[0-9][0-9][0-9][0-9].*sunrise/d" ' \
	'-e "/^make/d" '

# Manually added dependencies
REQUIRED_PACKAGES += editor/gnu-emacs

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += $(READLINE_PKG)
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gtk2
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/gd
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/graphics/wxwidgets-3
REQUIRED_PACKAGES += library/libwebp
REQUIRED_PACKAGES += library/qt6
REQUIRED_PACKAGES += library/wxwidgets-32
REQUIRED_PACKAGES += runtime/lua
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += x11/library/libx11
