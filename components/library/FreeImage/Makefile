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
# Copyright 2022, Daniel Chan
# Copyright 2022, Niklas Poslovski
#

BUILD_STYLE= justmake
USE_PARALLEL_BUILD= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		FreeImage
COMPONENT_VERSION_MAJOR=3
COMPONENT_VERSION_MINOR=19
COMPONENT_VERSION_PATCH=33
COMPONENT_VERSION=	$(COMPONENT_VERSION_MAJOR).$(COMPONENT_VERSION_MINOR).$(COMPONENT_VERSION_PATCH)
COMPONENT_SUMMARY=	A library project for developers to support popular graphics image formats
COMPONENT_PROJECT_URL=	https://github.com/danoli3/FreeImage
COMPONENT_SRC=	$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_VERSION).zip
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/refs/tags/$(COMPONENT_VERSION).zip
COMPONENT_ARCHIVE_HASH=	sha256:1cb76640a1ae700c0dcec1489bf46954f0f70177d476bb3ea60f4211115d88c5
COMPONENT_FMRI=		library/libfreeimage
COMPONENT_CLASSIFICATION=System/Libraries
COMPONENT_LICENSE=	GPLv3
COMPONENT_LICENSE_FILE=	license-gplv3.txt

TEST_TARGET= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

LDFLAGS += -L/usr/lib/$(MACH64) -ljpegxr

COMPONENT_POST_UNPACK_ACTION= \
	cp $(SOURCE_DIR)/../libfreeimage.pc $(SOURCE_DIR)/
	
COMPONENT_COPY_ACTION = \
	cp $(SOURCE_DIR)/Source/LibJPEG/transupp.h $(SOURCE_DIR)/Dist/ && rm -r $(SOURCE_DIR)/Source/Lib* $(SOURCE_DIR)/Source/ZLib $(SOURCE_DIR)/Source/OpenEXR $(SOURCE_DIR)/Source/Imath &&  cp -r $(SOURCE_DIR)/* $(@D)

COMPONENT_PRE_BUILD_ACTION = \
	echo -n "SRC" test ;\
	chmod +x $(@D)/gensrclist.sh;\
	chmod +x $(@D)/genfipsrclist.sh;\
	cd $(@D) && ./gensrclist.sh ;\
	cd $(@D) && ./genfipsrclist.sh ;\
	$(GSED) -i -e "s@MACH64@$(MACH64)@" $(@D)/Makefile.gnu

# The fork appends its bundled OpenJPH SIMD kernels to SRCS through
# scripts/vendor/openjph-simd.mk, but COMPONENT_COPY_ACTION deletes the
# whole Source/OpenEXR and Source/Imath trees (we link the system OpenEXR/
# Imath; the fork bundles Imath 3.1 headers whose ABI namespace Imath_3_1 does not
# match the installed libImath-3_2).  Turn the
# probe off so those objects are never requested.
COMPONENT_BUILD_GMAKE_ARGS="file=Makefile.gnu" FREEIMAGE_OPENJPH_SIMD=0

# The fork provides its own switches to build against the installed system
# codecs instead of the bundled copies under Source/Lib* (which
# COMPONENT_COPY_ACTION removes anyway).  Use them rather than patching the
# #include lines of every plugin.
FIFLAGS= -fPIC
FIFLAGS += -DFREEIMAGE_SYSTEM_LIBJPEG -DFREEIMAGE_SYSTEM_LIBPNG \
           -DFREEIMAGE_SYSTEM_LIBTIFF -DFREEIMAGE_SYSTEM_LIBOPENJPEG \
           -DFREEIMAGE_SYSTEM_LIBRAWLITE -DFREEIMAGE_SYSTEM_ZLIB \
           -DFREEIMAGE_SYSTEM_WEBP -DFREEIMAGE_SYSTEM_JXR \
           -DFREEIMAGE_SYSTEM_OPENEXR

# PluginJXR.cpp is compiled to a stub unless INCLUDE_LIB_JXR is truthy; the
# fork's own makefile only sets it for the bundled tree, so ask for the
# installed jxrlib explicitly (the pkg-config module libjxr supplies the real -I paths).
FIFLAGS += -DINCLUDE_LIB_JXR=1
FIFLAGS += -fexceptions
FIFLAGS += -fvisibility=default

CFLAGS += $(FIFLAGS)
CXXFLAGS += $(FIFLAGS)
CXXFLAGS += -Wno-ctor-dtor-privacy

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += $(JPEG_IMPLEM_PKG)
REQUIRED_PACKAGES += image/library/libpng16
REQUIRED_PACKAGES += image/library/libraw
REQUIRED_PACKAGES += image/library/libtiff
REQUIRED_PACKAGES += image/library/openjpeg
REQUIRED_PACKAGES += library/imath
REQUIRED_PACKAGES += library/jxrlib
REQUIRED_PACKAGES += library/libwebp
REQUIRED_PACKAGES += library/openexr
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += system/library
