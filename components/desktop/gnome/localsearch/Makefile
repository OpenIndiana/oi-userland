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

COMPONENT_NAME=		localsearch
HUMAN_VERSION=		3.12.0
COMPONENT_REVISION=	1
COMPONENT_SUMMARY=	LocalSearch (Tracker 3 miners) - file system indexer and metadata extractor
COMPONENT_ARCHIVE_HASH=	\
	sha256:4bf45440ce7a899f2eca4d20343d31fc620fa2a3fe53bb929de244305330e930
COMPONENT_FMRI=		library/desktop/search/localsearch
COMPONENT_CLASSIFICATION=	Applications/System Utilities
COMPONENT_LICENSE=	LGPL-2.1-or-later AND GPL-2.0-or-later AND BSD-3-Clause AND bzip2-1.0.6

include $(WS_MAKE_RULES)/gnome.mk
include $(WS_MAKE_RULES)/common.mk

# GNU msgfmt is expected
PATH=			$(PATH.gnu)

CONFIGURE_OPTIONS +=	-Dsystemd_user_services=false
# The metadata extractor sandbox uses seccomp and landlock, and the file
# monitor can use fanotify: all three are Linux kernel interfaces
CONFIGURE_OPTIONS +=	-Dseccomp=false
CONFIGURE_OPTIONS +=	-Dlandlock=disabled
CONFIGURE_OPTIONS +=	-Dfanotify=disabled
# The audio and video extractors need FFmpeg (libav) or MediaInfo, which are
# in the hipster-encumbered repository
CONFIGURE_OPTIONS +=	-Dlibav=disabled
CONFIGURE_OPTIONS +=	-Dlibmediainfo=disabled
# exempi (XMP), libcue (CUE sheets), libgxps (XPS) and libosinfo (ISO
# images) are not packaged
CONFIGURE_OPTIONS +=	-Dxmp=disabled
CONFIGURE_OPTIONS +=	-Dcue=disabled
CONFIGURE_OPTIONS +=	-Dxps=disabled
CONFIGURE_OPTIONS +=	-Diso=disabled

# helper target
update-license-file: patch
	( \
		printf -- '--- COPYING ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING ; \
		printf -- '\n\n--- COPYING.LGPL ----------------------------------------------------------\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING.LGPL ; \
		printf -- '--- COPYING.GPL -----------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/COPYING.GPL ; \
		printf -- '\n\n--- src/common/valgrind.h -------------------------------------------------\n\n' ; \
		$(GSED) -n '1,56p' $(SOURCE_DIR)/src/common/valgrind.h ; \
		printf -- '\n\n--- utils/trackertestutils/psutil_mini.py ---------------------------------\n\n' ; \
		$(GSED) -n '1,8p' $(SOURCE_DIR)/utils/trackertestutils/psutil_mini.py \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# The tests talk to a D-Bus session bus; run them in a private one.
TEST_REQUIRED_PACKAGES +=	system/library/dbus
# the configuration tests change the miner settings through dconf
TEST_REQUIRED_PACKAGES +=	gnome/config/dconf
# the writeback tests write tags and album art with GStreamer elements from
# gst-plugins-good (id3v2mux, mp4mux)
TEST_REQUIRED_PACKAGES +=	library/audio/gstreamer/plugin/good
# the FAM file monitor the functional tests use (see below)
TEST_REQUIRED_PACKAGES +=	library/file-monitor/gamin
TEST_REQUIRED_PACKAGES.python +=	library/python/pygobject
COMPONENT_TEST_CMD =	/usr/bin/dbus-run-session -- $(MESON) test
COMPONENT_TEST_ARGS =	--no-rebuild
COMPONENT_TEST_TARGETS =
# The FAM file monitor (gamin) reports changes later than inotify; with it a
# whole functional test file takes longer than upstream's 120 s limit
COMPONENT_TEST_ARGS +=	--timeout-multiplier 3
# The tests expand "~" from HOME and keep their data and caches below it
COMPONENT_PRE_TEST_ACTION +=	$(MKDIR) $(@D)/.home ;
COMPONENT_TEST_ENV +=	HOME=$(@D)/.home
# The functional tests set GIO_MODULE_DIR to the directory of their mock
# volume monitor, which hides the system GIO modules.  GLib on illumos has
# no built-in file monitor; link the FAM monitor (gamin) and the dconf
# settings backend there, as a desktop session has them
COMPONENT_PRE_TEST_ACTION += \
	$(SYMLINK) -f $(USRLIBDIR.$(BITS))/gio/modules/libgiofam.so \
	    $(USRLIBDIR.$(BITS))/gio/modules/libdconfsettings.so \
	    $(@D)/tests/functional-tests/mockvolumemonitor/ ;
# The await timeout upstream CI uses; the FAM file monitor (gamin) reports
# changes up to a second later than inotify
COMPONENT_TEST_ENV +=	TRACKER_TESTS_AWAIT_TIMEOUT=60

ifeq ($(MACH),sparc)
REQUIRED_PACKAGES += system/library/math
endif

# Build time dependency (manual pages)
REQUIRED_PACKAGES +=	text/asciidoc
# meson.build requires gobject-introspection-1.0 for its typelib directory
REQUIRED_PACKAGES +=	library/desktop/gobject/gobject-introspection
# python-dbusmock is needed to configure the functional tests
REQUIRED_PACKAGES.python +=	library/python/python-dbusmock

# Auto-generated dependencies
REQUIRED_PACKAGES += $(ICU_LIBRARY_PKG)
REQUIRED_PACKAGES += $(JPEG_IMPLEM_PKG)
REQUIRED_PACKAGES += developer/icu
REQUIRED_PACKAGES += image/library/gexiv2
REQUIRED_PACKAGES += image/library/libpng16
REQUIRED_PACKAGES += image/library/libtiff
REQUIRED_PACKAGES += library/audio/gstreamer
REQUIRED_PACKAGES += library/audio/gstreamer/plugin/base
REQUIRED_PACKAGES += library/desktop/libgsf
REQUIRED_PACKAGES += library/giflib
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/gnome/tinysparql
REQUIRED_PACKAGES += library/libpoppler
REQUIRED_PACKAGES += library/libwebp
REQUIRED_PACKAGES += library/libxml2
REQUIRED_PACKAGES += library/libzip
REQUIRED_PACKAGES += library/media-player/totem-pl-parser
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/upower
