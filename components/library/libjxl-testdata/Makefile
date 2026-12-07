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

# The testdata repository has no releases.  libjxl pins this commit as its
# testdata git submodule (in 0.12.0, 0.13.0 and main); the version is the
# date of the commit.
COMPONENT_NAME=		libjxl-testdata
COMPONENT_VERSION=	20250513
COMPONENT_COMMIT=	73695d303670c90e4d506ea89d9901b081385089
COMPONENT_SUMMARY=	Test images for the libjxl test suite
COMPONENT_PROJECT_URL=	https://github.com/libjxl/testdata
COMPONENT_SRC=		testdata-$(COMPONENT_COMMIT)
COMPONENT_ARCHIVE=	$(COMPONENT_NAME)-$(COMPONENT_COMMIT).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:380a58890e11513d34f1ed1e686e3c2cee97931cc9faaa80b33fd6c8d2640301
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/$(COMPONENT_COMMIT).tar.gz
COMPONENT_FMRI=		image/library/libjxl-testdata
COMPONENT_CLASSIFICATION=	System/Multimedia Libraries
COMPONENT_LICENSE=	CC-BY-4.0 AND CC0-1.0 AND Apache-2.0 AND LicenseRef-PngSuite

BUILD_TARGET=		$(BUILD_$(MK_BITS))
INSTALL_TARGET=		$(INSTALL_$(MK_BITS))
# Test images only: there is nothing to test here
TEST_TARGET=		$(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# libjxl finds the images through its JPEGXL_TEST_DATA_PATH CMake option
TESTDATA_DIR=		$(USRSHAREDIR)/libjxl/testdata

$(BUILD_$(MK_BITS)): $(SOURCE_DIR)/.prep
	$(MKDIR) $(@D)
	$(TOUCH) $@

$(INSTALL_$(MK_BITS)): $(BUILD_$(MK_BITS))
	$(MKDIR) $(PROTO_DIR)$(TESTDATA_DIR)
	$(GTAR) cpf - -C $(SOURCE_DIR) --exclude './.*' . | \
		$(GTAR) xpf - -C $(PROTO_DIR)$(TESTDATA_DIR)
	$(TOUCH) $@

# The images are CC-BY-4.0; the ones in external/ have their own licenses.
update-license-file: prep
	( \
		printf -- '--- LICENSE ---------------------------------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/LICENSE ; \
		printf -- '\n--- external/Compact-ICC-Profiles/license ---------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/external/Compact-ICC-Profiles/license ; \
		printf -- '\n\n\n--- external/pngsuite/PngSuite.LICENSE ------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/external/pngsuite/PngSuite.LICENSE ; \
		printf -- '\n--- external/raw.pixls/LICENSE.md -----------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/external/raw.pixls/LICENSE.md ; \
		printf -- '\n\n--- external/wesaturate/LICENSE.md ----------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/external/wesaturate/LICENSE.md ; \
		printf -- '\n\n--- external/wide-gamut-tests/LICENSE -------------------------------------\n\n' ; \
		$(CAT) $(SOURCE_DIR)/external/wide-gamut-tests/LICENSE \
	) > $(COMPONENT_DIR)/$(COMPONENT_LICENSE_FILE)

# Auto-generated dependencies
