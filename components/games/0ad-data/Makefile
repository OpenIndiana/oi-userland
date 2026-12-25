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

BUILD_STYLE=		archive
BUILD_BITS=		NO_ARCH
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		0ad-data
COMPONENT_VERSION=	0.28.0
COMPONENT_SUMMARY=	0 A.D. - game data (art, audio, maps, scripts)
COMPONENT_DESCRIPTION=	The art, audio, maps, scripts and user interface of \
	0 A.D., the free, open-source real-time strategy game of ancient \
	warfare by Wildfire Games, in the two mods 'mod' and 'public'. \
	The engine is in games/0ad.
COMPONENT_PROJECT_URL=	https://play0ad.com/
COMPONENT_SRC=		0ad-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC)-unix-data.tar.xz
COMPONENT_ARCHIVE_HASH=	\
	sha256:e844b30ae2102c47e0a4fff2f0e0ef05ba0cebb1890aa72276fa12457c39526f
COMPONENT_ARCHIVE_URL=	https://releases.wildfiregames.com/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		games/0ad-data
COMPONENT_CLASSIFICATION=	Applications/Games
COMPONENT_LICENSE=	GPL-2.0-or-later AND CC-BY-SA-3.0 AND \
	(GPL-3.0-or-later WITH Font-exception-2.0) AND OFL-1.1 AND \
	Bitstream-Vera AND BSD-3-Clause AND MIT AND ODbL-1.0

# The data is only used by games/0ad, which is built for x86 only.
BUILD_ARCH=		i386
ifeq ($(MACH),$(BUILD_ARCH))
BUILD_TARGET=		$(BUILD_$(MK_BITS))
INSTALL_TARGET=		$(INSTALL_$(MK_BITS))
# Data files only, nothing to test.
TEST_TARGET=		$(NO_TESTS)
endif

include $(WS_MAKE_RULES)/common.mk

ZEROAD_DATADIR=		$(PROTOUSRSHAREDIR)/0ad

$(BUILD_$(MK_BITS)): $(SOURCE_DIR)/.prep
	$(MKDIR) $(@D)
	$(TOUCH) $@

$(INSTALL_$(MK_BITS)): $(BUILD_$(MK_BITS))
	$(MKDIR) $(ZEROAD_DATADIR)
	$(CP) -R $(SOURCE_DIR)/binaries/data/config \
		$(SOURCE_DIR)/binaries/data/mods \
		$(SOURCE_DIR)/binaries/data/tools $(ZEROAD_DATADIR)/
	$(TOUCH) $@

# The license texts are inside the mod archives, next to the files they
# cover; the two shaders from NVIDIA and AMD carry theirs in a header.
# LICENSE_TRIM ends every text with a newline (two have none) and drops
# leading and trailing empty lines.  The texts are kept
# as upstream wrote them: the FreeFont and Biolinum ones, for example, have
# one line per paragraph.
UNZIP=		/usr/bin/unzip
ZEROAD_MODS=	$(SOURCE_DIR)/binaries/data/mods
LICENSE_TRIM=	$(GSED) -e '$$a\' | $(GSED) -e '/./,$$!d' -e :a -e '/^\n*$$/{$$d;N;ba' -e '}'
LICENSE_HEADER=	$(GSED) -n -e '/Copyright/,/SUCH DAMAGE\|DEALINGS IN THE SOFTWARE/s,^// \?,,p'

update-license-file: prep
	( \
		printf -- '--- mods/mod/art/LICENSE.txt ----------------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'art/LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/audio/LICENSE.txt --------------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'audio/LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/public/art/LICENSE.txt -------------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/public/public.zip 'art/LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/public/audio/LICENSE.txt -----------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/public/public.zip 'audio/LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/public/maps/random/LICENSE.txt -----------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/public/public.zip 'maps/random/LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/fonts/LICENSE.txt --------------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'fonts/LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/fonts/DejaVu-LICENSE.txt -------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'fonts/DejaVu-LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/fonts/FreeFont-LICENSE.txt -----------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'fonts/FreeFont-LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/fonts/LibBiolinum-LICENSE.txt --------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'fonts/LibBiolinum-LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/fonts/source-han-sans -LICENSE.txt ---------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'fonts/source-han-sans -LICENSE.txt' | $(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/shaders/glsl/fxaa.fs -----------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'shaders/glsl/fxaa.fs' | $(LICENSE_HEADER) | \
			$(LICENSE_TRIM) ; \
		printf -- '\n\n--- mods/mod/shaders/glsl/cas.fs ------------------------------------------\n\n' ; \
		$(UNZIP) -p $(ZEROAD_MODS)/mod/mod.zip 'shaders/glsl/cas.fs' | $(LICENSE_HEADER) | \
			$(LICENSE_TRIM) \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# Auto-generated dependencies
