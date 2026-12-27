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
# Copyright (c) 2011, 2012, Oracle and/or its affiliates. All rights reserved.
# Copyright (c) 2020, Michal Nowak
# Copyright (c) 2023, Klaus Ziegler
#

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=         tcl
COMPONENT_VERSION=      8.6.17
COMPONENT_REVISION=     1
COMPONENT_SUMMARY=		Tcl - portable scripting environment
COMPONENT_DESCRIPTION=	Tcl is a dynamic programming language used in web and desktop applications, networking, administration, testing and many more applications
COMPONENT_PROJECT_URL=	https://core.tcl-lang.org/
COMPONENT_SRC=          $(COMPONENT_NAME)$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=      $(COMPONENT_NAME)-core$(COMPONENT_VERSION)-src.tar.gz
COMPONENT_ARCHIVE_HASH= sha256:a1d8cbe44b38beaa29fc2130c4e7b79b8bf02e2bcc028ffefd7a25a2122202a0
COMPONENT_ARCHIVE_URL=  https://prdownloads.sourceforge.net/$(COMPONENT_NAME)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=			runtime/tcl-8
COMPONENT_CLASSIFICATION=	Development/Other Languages
COMPONENT_LICENSE=	BSD-like
COMPONENT_LICENSE_FILE=	license.terms
COMPONENT_ANITYA_ID=	392805

# With the default directories, configure.mk would pass --includedir=/usr/include
CONFIGURE_DEFAULT_DIRS= no

include $(WS_MAKE_RULES)/common.mk

# The major.minor release series of COMPONENT_VERSION (8.6 for 8.6.17);
# the patch level is not part of it.
TCL_VERSION = $(basename $(COMPONENT_VERSION))

# Install every Tcl version into its own subdirectory; TCL_ROOT comes from
# shared-macros.mk and follows TCL_VERSION.
CONFIGURE_PREFIX = $(TCL_ROOT)

PKG_VARS += TCL_VERSION

# replace the literal version with a macro.
GENERATE_EXTRA_SED += -e 's/$(subst .,\.,$(TCL_VERSION))/$$(TCL_VERSION)/g'

COMPONENT_PREP_ACTION= ( \
	cd $(SOURCE_DIR)/unix ; autoreconf -f; \
	cd ../doc; \
	for i in *.n ; do manbase="$$(basename "$$i" .n)"; $(MV) "$$i" "$${manbase}.1t"; done ; \
    for i in *.3 ; do manbase="$$(basename "$$i" .3)"; $(MV) "$$i" "$${manbase}.3tcl"; done )

CLONEY_MODE= symlink

CONFIGURE_SCRIPT= $(SOURCE_DIR)/unix/configure

CONFIGURE_OPTIONS += --enable-shared
CONFIGURE_OPTIONS += --enable-man-symlinks
CONFIGURE_OPTIONS += --enable-threads
CONFIGURE_OPTIONS += --enable-64bit
ifeq ($(strip $(MACH)),sparc)
CONFIGURE_OPTIONS += --enable-64bit-vis
endif
# Tcl's default library directory is $(prefix)/lib
CONFIGURE_OPTIONS += --libdir=$(CONFIGURE_PREFIX)/lib/$(MACH64)
# Keep the platform independent Tcl scripting library at its customary
# location /usr/lib/tcl$(TCL_VERSION); foreign packages may install below
# it.  The /usr/lib/tcl8/<version> directory is not relocated either.
CONFIGURE_ENV += TCL_LIBRARY=/usr/lib/tcl$(TCL_VERSION)

# Links shared by Tcl 8 and Tcl 9 use the Tcl mediator.  Version-specific
# and compatibility links are deliberately left unmediated in tcl.p5m.
# create-symlinks takes proto-relative sources and expands the globs inside
# the proto area.
COMPONENT_POST_INSTALL_ACTION += \
	$(call create-symlinks,$(CONFIGURE_PREFIX)/include/*,$(USRINCDIR)) ;
COMPONENT_POST_INSTALL_ACTION += \
	$(call create-symlinks,$(CONFIGURE_PREFIX)/bin/*,$(USRBINDIR)) ;
COMPONENT_POST_INSTALL_ACTION += \
	$(call create-symlinks,$(addprefix $(CONFIGURE_PREFIX)/lib/$(MACH64)/,libtcl$(TCL_VERSION).so libtclstub$(TCL_VERSION).a tclConfig.sh tclooConfig.sh),$(USRLIBDIR.$(BITS))) ;
COMPONENT_POST_INSTALL_ACTION += \
	$(call create-symlinks,$(CONFIGURE_PREFIX)/lib/$(MACH64)/pkgconfig/tcl.pc,$(USRLIBDIR.$(BITS))/pkgconfig) ;
COMPONENT_POST_INSTALL_ACTION += \
	$(call create-symlinks,$(addprefix $(CONFIGURE_PREFIX)/share/man/,man1t man3tcl),$(USRSHAREMANDIR)) ;
COMPONENT_POST_INSTALL_ACTION += \
	$(call create-symlinks,$(CONFIGURE_PREFIX)/share/man/man1/tclsh.1,$(USRSHAREMAN1DIR)) ;
# Keep the traditional config-file and man-page paths as compatibility
# links for existing consumers; they are not mediated.
COMPONENT_POST_INSTALL_ACTION += \
	$(RM) $(PROTO_DIR)/usr/bin/tclsh ; \
	$(SYMLINK) ../tcl/$(TCL_VERSION)/bin/tclsh$(TCL_VERSION) $(PROTO_DIR)/usr/bin/tclsh ;
COMPONENT_POST_INSTALL_ACTION += \
	$(RM) $(PROTO_DIR)/usr/lib/tclConfig.sh ; \
	$(SYMLINK) $(MACH64)/tclConfig.sh $(PROTO_DIR)/usr/lib/tclConfig.sh ;
COMPONENT_POST_INSTALL_ACTION += \
	$(RM) $(PROTO_DIR)/usr/lib/tclooConfig.s ; \
	$(SYMLINK) $(MACH64)/tclooConfig.sh $(PROTO_DIR)/usr/lib/tclooConfig.s ;
# Tcl itself does not install a man page for the library; ship ours in
# the versioned directory and link the customary path to it.
COMPONENT_POST_INSTALL_ACTION += \
	$(MKDIR) $(PROTO_DIR)/usr/tcl/$(TCL_VERSION)/share/man/man3 ; \
	$(CP) $(COMPONENT_DIR)/files/libtcl.3 $(PROTO_DIR)/usr/tcl/$(TCL_VERSION)/share/man/man3/libtcl.3 ; \
	$(CHMOD) 0444 $(PROTO_DIR)/usr/tcl/$(TCL_VERSION)/share/man/man3/libtcl.3 ; \
	$(MKDIR) $(PROTO_DIR)/usr/share/man/man3 ; \
	$(RM) $(PROTO_DIR)/usr/share/man/man3/libtcl.3 ; \
	$(SYMLINK) ../../../tcl/$(TCL_VERSION)/share/man/man3/libtcl.3 $(PROTO_DIR)/usr/share/man/man3/libtcl.3 ;

# if test does not run the first, try second time, then it
# will show no diffs - some kind of a ping pong play.
COMPONENT_TEST_TARGETS= test
COMPONENT_TEST_TRANSFORMS= \
	'-n' \
	'-e "/^LD_LIBRARY_PATH/d"' \
	'-e "/all\.tcl/p"' \
	'-e "/Files/p"'

# Auto-generated dependencies
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
