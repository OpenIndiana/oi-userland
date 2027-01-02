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
# Copyright 2016 Josef 'Jeff' Sipek <jeffpc@josefsipek.net>
# Copyright 2016 Jim Klimov <jimklimov@gmail.com>
# Copyright 2018 Harry Liebel <hliebel@gmail.com>
# Copyright 2026 isoriano1968
#

BUILD_STYLE=		cmake
USE_DEFAULT_TEST_TRANSFORMS=	yes
USE_PARALLEL_BUILD=	yes
include ../../../../make-rules/shared-macros.mk

COMPONENT_NAME=		openttd
COMPONENT_VERSION=	15.3
COMPONENT_PROJECT_URL=	https://www.openttd.org/
COMPONENT_FMRI=		games/openttd/openttd-core
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC)-source.tar.xz
COMPONENT_ARCHIVE_HASH=	\
	sha256:5ea21eea7d59c78a42071924ac18c6bc0116088f2e96b14cfee9369175973be7
COMPONENT_ARCHIVE_URL=	https://cdn.openttd.org/openttd-releases/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_LICENSE=	GPL-2.0-only AND Zlib AND MIT AND Unicode-DFS-2016 AND (BSD-2-Clause OR CC0-1.0)
COMPONENT_SUMMARY=	OpenTTD is an open source simulation game based upon Transport Tycoon Deluxe
COMPONENT_CLASSIFICATION=	Applications/Games

include $(WS_MAKE_RULES)/common.mk

# Without a build type OpenTTD builds a Debug binary.
CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release

# std::source_location puts the full path of each source file into the
# binary (assertion and window messages); map it so no build path is
# delivered.
CXXFLAGS += -ffile-prefix-map=$(COMPONENT_DIR)/=

# The socket functions are in libsocket on illumos.
LDFLAGS += -lsocket

# Upstream installs the man page gzipped; ship it uncompressed.
COMPONENT_POST_INSTALL_ACTION += \
	$(GUNZIP) $(PROTOUSRSHAREMANDIR)/man6/openttd.6.gz ;

# The binary links in third-party code under other licenses; collect them
# from the source archive.
update-license-file: patch
	( \
		$(CAT) $(SOURCE_DIR)/COPYING.md ; \
		printf -- '\n\n--- src/3rdparty/squirrel/COPYRIGHT ---------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/src/3rdparty/squirrel/COPYRIGHT ; \
		printf -- '\n\n--- src/3rdparty/md5/md5.h ------------------------------------------------\n\n' ; \
		$(GSED) -n '3,25p' $(SOURCE_DIR)/src/3rdparty/md5/md5.h ; \
		printf -- '\n\n--- src/3rdparty/fmt/LICENSE.rst ------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/src/3rdparty/fmt/LICENSE.rst ; \
		printf -- '\n\n--- src/3rdparty/nlohmann/LICENSE.MIT -------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/src/3rdparty/nlohmann/LICENSE.MIT ; \
		printf -- '\n\n--- src/3rdparty/icu/LICENSE ----------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/src/3rdparty/icu/LICENSE ; \
		printf -- '\n\n--- src/3rdparty/monocypher/LICENCE.md ------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/src/3rdparty/monocypher/LICENCE.md ; \
		printf -- '\n\n--- src/3rdparty/openttd_social_integration_api/LICENSE -------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/src/3rdparty/openttd_social_integration_api/LICENSE \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# The regression tests play a game and need a graphics base set.
TEST_REQUIRED_PACKAGES += games/openttd/opengfx

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += $(ICU_LIBRARY_PKG)
REQUIRED_PACKAGES += compress/xz
REQUIRED_PACKAGES += developer/icu
REQUIRED_PACKAGES += image/library/libpng16
REQUIRED_PACKAGES += library/c++/harfbuzz
REQUIRED_PACKAGES += library/lzo
REQUIRED_PACKAGES += library/sdl2
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += multimedia/timidity++
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/fontconfig
REQUIRED_PACKAGES += system/library/freetype-2
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += web/curl
