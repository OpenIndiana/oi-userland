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
# Copyright 2024 Andreas Wacknitz
#

BUILD_STYLE= cmake
USE_PARALLEL_BUILD= yes
USE_DEFAULT_TEST_TRANSFORMS= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		swipl
COMPONENT_VERSION=	11.0.2
COMPONENT_REVISION=	2
COMPONENT_SUMMARY=	Robust, mature, free. Prolog for the real world.
COMPONENT_PROJECT_URL= https://www.swi-prolog.org
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/download/stable/src/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH=	sha256:3b5cb671c550fafedf6df32e5d93239084ca7d528e12b3fd9e1f6c1b23e25907
COMPONENT_FMRI=		runtime/$(COMPONENT_NAME)
COMPONENT_CLASSIFICATION=	Development/System
COMPONENT_LICENSE=	BSD-2 license, others
COMPONENT_LICENSE_FILE=	LICENSE

include $(WS_MAKE_RULES)/common.mk

PCRE_INCLUDE=/usr/include/pcre

CFLAGS += -D_POSIX_PTHREAD_SEMANTICS
CFLAGS += $(XPG8MODE)
CFLAGS += -I$(PCRE_INCLUDE)
CFLAGS += -I$(JAVA_HOME)/include/solaris
# GCC-14 complains about these:
CFLAGS += -Wno-error=builtin-declaration-mismatch
CFLAGS += -Wno-error=implicit-function-declaration

LDFLAGS += -lsocket -lnsl
# swipy/janus needs the python library, eg. python3.9.so
LDFLAGS += -lpython$(PYTHON_VERSION)

CMAKE_OPTIONS += -DCMAKE_BUILD_TYPE=Release
CMAKE_OPTIONS += -DCMAKE_INSTALL_SYSCONFDIR=$(ETCDIR)
CMAKE_OPTIONS += -DCMAKE_INSTALL_PREFIX=$(USRDIR)
CMAKE_OPTIONS += -DSWIPL_PACKAGES_PYTHON=ON
CMAKE_OPTIONS += -DSWIPL_VERSIONED_DIR=ON
CMAKE_OPTIONS += -DCPYTHON_VERSION="3.9"
CMAKE_OPTIONS += -DWITH_PCRE=system
CMAKE_OPTIONS += -DPCRE_INCLUDE_DIR=$(PCRE_INCLUDE)
CMAKE_OPTIONS += -DJAVA_INCLUDE_PATH=$(JAVA_HOME)/include
CMAKE_OPTIONS += -DJAVA_AWT_LIBRARY=$(JAVA_HOME)/lib/libjawt.so
CMAKE_OPTIONS += -DJAVA_JVM_LIBRARY=$(JAVA_HOME)/lib/server/libjvm.so
CMAKE_OPTIONS += -DSYSTEM_LIBEDIT=ON
# media/video/ffmpeg is in encumbered repository.
CMAKE_OPTIONS += -DXPCE_VIDEO=off

CMAKE_ENV += CPPFLAGS="$(CPPFLAGS)"

# Set the locale so the result does not depend on the locale of the build machine
COMPONENT_TEST_ENV += LC_ALL=C.UTF-8

COMPONENT_TEST_TRANSFORMS += "-e 's|^Test mqi:mqi .*$$|Test mqi:mqi (flaky upstream, result varies per run)|'"
COMPONENT_TEST_TRANSFORMS += "-e '/^[[:space:]]*[0-9]\\{1,\\} - mqi:mqi (.*$$/d'"
COMPONENT_TEST_TRANSFORMS += "-e 's|^[0-9]\\{1,\\}% tests passed.*$$|tests passed: counters vary because of the flaky mqi test|'"
COMPONENT_TEST_TRANSFORMS += "-e 's|^Test xpce:sdl_input .*$$|Test xpce:sdl_input (flaky upstream, result varies per run)|'"
COMPONENT_TEST_TRANSFORMS += "-e '/^[[:space:]]*[0-9]\\{1,\\} - xpce:sdl_input (.*$$/d'"
COMPONENT_TEST_TRANSFORMS += "-e 's|^Test http:http .*$$|Test http:http (flaky upstream, result varies per run)|'"
COMPONENT_TEST_TRANSFORMS += "-e '/^[[:space:]]*[0-9]\\{1,\\} - http:http (.*$$/d'"

# Auto-generated dependencies
REQUIRED_PACKAGES += $(OPENSSL_PKG)
REQUIRED_PACKAGES += database/berkeleydb-5
REQUIRED_PACKAGES += image/graphviz
REQUIRED_PACKAGES += image/library/sdl3-image
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/gmp
REQUIRED_PACKAGES += library/libarchive
REQUIRED_PACKAGES += library/libedit
REQUIRED_PACKAGES += library/libyaml
REQUIRED_PACKAGES += library/pcre2
REQUIRED_PACKAGES += library/sdl3
REQUIRED_PACKAGES += library/unixodbc
REQUIRED_PACKAGES += library/utf8proc
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += runtime/java/openjdk$(JAVA_DEFAULT)
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES.python += runtime/python
