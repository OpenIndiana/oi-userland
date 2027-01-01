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
# Copyright 2016 Alexander Pyhalov
#

BUILD_STYLE = meson
USE_DEFAULT_TEST_TRANSFORMS = yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         dia
COMPONENT_VERSION=      0.97.3
COMPONENT_REVISION=	6
GIT_COMMIT_ID=		1339609fdbbecc9cd54f11c68a740a6fcb90ad52
COMPONENT_PROJECT_URL=	https://gitlab.gnome.org/GNOME/dia
COMPONENT_SUMMARY=      Dia Diagram Editor
COMPONENT_SRC=          $(COMPONENT_NAME)-$(GIT_COMMIT_ID)
COMPONENT_ARCHIVE=      $(COMPONENT_SRC).tar.bz2
COMPONENT_ARCHIVE_HASH= \
	sha256:60f8eb8d488e3abb7c269752481aa5acf6e500444c780266e9014f78a72bfe53
COMPONENT_ARCHIVE_URL=	https://gitlab.gnome.org/GNOME/dia/-/archive/$(GIT_COMMIT_ID)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=         editor/diagram/dia
COMPONENT_CLASSIFICATION=Applications/Graphics and Imaging
COMPONENT_LICENSE=	GPL-2.0-only
COMPONENT_LICENSE_FILE= COPYING

include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is needed
PATH=$(PATH.gnu)

TESTING_NEEDS_XSERVER = yes
TESTING_NEEDS_FONTCONFIG_CACHE = yes

# Manually added build dependencies
REQUIRED_PACKAGES += text/intltool
REQUIRED_PACKAGES += data/docbook/xsl

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/graphene
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/desktop/xpm-pixbuf
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/libpoppler
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += library/libxslt
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES.python += runtime/python
