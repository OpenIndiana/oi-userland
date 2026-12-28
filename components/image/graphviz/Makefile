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
# Copyright 2023 Friedrich Kink
#

USE_PARALLEL_BUILD= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=			graphviz
COMPONENT_VERSION=		16.1.3
COMPONENT_REVISION=		1
COMPONENT_DESCRIPTION=	The Graphviz layout programs take descriptions of graphs in a \
            simple text language, and make diagrams in useful formats, such as images and SVG \
            for web pages, PDF or PostScript for inclusion in other documents; or display in an \
            interactive graph browser.  Graphviz has many useful features for concrete diagrams, \
            such as options for colors, fonts, tabular node layouts, line styles, hyperlinks, \
            and custom shapes.
COMPONENT_SUMMARY=		Graph visualization software
COMPONENT_PROJECT_URL=	https://www.graphviz.org/
COMPONENT_SRC=			$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=		$(COMPONENT_SRC).tar.xz
COMPONENT_ARCHIVE_HASH= sha256:aa41b9b8f670bc5e898b79ea450751c4f8a6c726c5e15b5a76b0e083e88fd823
COMPONENT_ARCHIVE_URL=	https://gitlab.com/api/v4/projects/4207231/packages/generic/graphviz-releases/$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=			image/graphviz
COMPONENT_CLASSIFICATION=	Applications/System Utilities
COMPONENT_LICENSE=		EPL1.0
COMPONENT_LICENSE_FILE=	COPYING

COMPONENT_FMRI.graphviz-go =		$(COMPONENT_FMRI)/graphviz-go
COMPONENT_SUMMARY.graphviz-go =		Go bindings for Graphviz

COMPONENT_FMRI.graphviz-guile =		$(COMPONENT_FMRI)/graphviz-guile
COMPONENT_SUMMARY.graphviz-guile =	Guile bindings for Graphviz

COMPONENT_FMRI.graphviz-java =		$(COMPONENT_FMRI)/graphviz-java
COMPONENT_SUMMARY.graphviz-java =	Java bindings for Graphviz

COMPONENT_FMRI.graphviz-lua =		$(COMPONENT_FMRI)/graphviz-lua
COMPONENT_SUMMARY.graphviz-lua =	Lua bindings for Graphviz

COMPONENT_FMRI.graphviz-php =		$(COMPONENT_FMRI)/graphviz-php
COMPONENT_SUMMARY.graphviz-php =	PHP bindings for Graphviz

COMPONENT_FMRI.graphviz-ruby =		$(COMPONENT_FMRI)/graphviz-ruby
COMPONENT_SUMMARY.graphviz-ruby =	Ruby bindings for Graphviz

COMPONENT_FMRI.graphviz-tcl =		$(COMPONENT_FMRI)/graphviz-tcl
COMPONENT_SUMMARY.graphviz-tcl =	Tcl bindings for Graphviz

TEST_TARGET= $(NO_TESTS)
include $(WS_MAKE_RULES)/common.mk

CFLAGS += $(XPG6MODE)

PHP_VERSION = 8.4
PHPVER = $(subst .,,$(PHP_VERSION))

COMPONENT_PREP_ACTION= ( \
	cd $(@D) && PATH="$(PATH)" libtoolize -cf && \
	aclocal && \
	autoconf -f -I m4 && \
	autoheader && \
	automake --add-missing)

# The language bindings are re-linked while installing.  Put the libraries built
# in this tree first on the linker search path, otherwise the link picks up
# whatever graphviz happens to be installed in /usr/lib, which breaks as soon as
# a new release raises the library sonames.
GV_LIB_SUBDIRS = cdt cgraph expr gvc pathplan xdot gvpr
LDFLAGS += $(GV_LIB_SUBDIRS:%=-L$(BUILD_DIR)/$(MACH64)/lib/%/.libs)
# The perl bindings record DT_NEEDED libperl.so, which lives in the perl core
# directory rather than in /usr/lib.  Add that directory to the run path so that
# pkgdepend can map the file to runtime/perl.
LDFLAGS += -R/usr/perl5/$(PERL_VERSION)/lib/$(PERL_ARCH)/CORE
CONFIGURE_ENV += LDFLAGS="$(LDFLAGS)"

# configure
CONFIGURE_ENV += LIBPOSTFIX="/$(MACH64)"
# --with-javaincludedir allows for only one directory and we need two
CONFIGURE_ENV += JAVA_INCLUDES="-I$(JAVA_HOME)/include -I$(JAVA_HOME)/include/solaris"
CONFIGURE_ENV += PERL=$(PERL)
CONFIGURE_ENV += PYTHON=$(PYTHON)
CONFIGURE_ENV += RUBY=$(RUBY)
CONFIGURE_ENV += RUBY_VER=$(RUBY_VERSION)

# Do not disable libtool dependency tracking: the language bindings must link the
# libraries built in this tree.  With tracking disabled libtool falls back to the
# libraries already installed in /usr/lib, which breaks as soon as a release bumps
# the library sonames (pkgdepend then cannot resolve the stale soname).
CONFIGURE_OPTIONS += --disable-man-pdfs
CONFIGURE_OPTIONS += --disable-sharp
CONFIGURE_OPTIONS += --disable-ocaml
CONFIGURE_OPTIONS += --enable-php
CONFIGURE_OPTIONS += --disable-python
CONFIGURE_OPTIONS += --enable-python3
CONFIGURE_OPTIONS += --disable-r
CONFIGURE_OPTIONS += --enable-lefty
CONFIGURE_OPTIONS += --without-included-ltdl
CONFIGURE_OPTIONS += --without-devil
CONFIGURE_OPTIONS += --without-visio
CONFIGURE_OPTIONS += --without-lasi
CONFIGURE_OPTIONS += --without-gtkgl
CONFIGURE_OPTIONS += --without-gtkglext
CONFIGURE_OPTIONS += --without-ann
CONFIGURE_OPTIONS += --without-qt
CONFIGURE_OPTIONS += --without-smyrna

# fix java, lua, ocaml, python, ruby man pages
COMPONENT_POST_INSTALL_ACTION += \
	cd $(PROTOUSRSHAREMAN3DIR) ; \
	for e in java lua ocaml python ruby guile go php perl; do \
		for f in *.3$$e ; do \
			$(MV) $$f $${f%.3$$e}-$$e.3 ; \
		done ; \
	done ;

# The Tcl bindings' man pages are installed as *.3tcl; they used to be moved
# to man3tcl with compatibility links under man3, but runtime/tcl-8 now
# occupies man3tcl with a mediator link, so deliver them directly under
# man3 with the -tcl suffix (the names the links already used).
COMPONENT_POST_INSTALL_ACTION += \
	cd $(PROTOUSRSHAREMAN3DIR) ; \
	for f in *.3tcl ; do \
		$(MV) $$f $${f%.3tcl}-tcl.3 ; \
	done ;

# python vendor-packages
COMPONENT_POST_INSTALL_ACTION += \
	cd $(PROTOUSRLIBDIR)/python$(PYTHON_VERSION) ; \
	$(RM) -r vendor-packages ; \
	$(MV) site-packages vendor-packages ;

# python interpreter 
COMPONENT_POST_INSTALL_ACTION += \
	$(GSED) -i -e '1 s:\#!/usr/bin/env python[0-9.]*:\#!/usr/bin/python$(PYTHON_VERSION):' \
        $(PROTOUSRBINDIR)/dot_sandbox ;

PYVER_SHORT = $(subst .,,$(PYTHON_VERSION))

# Graphviz installs the python extension module as a plain "_gv.so".
COMPONENT_POST_INSTALL_ACTION += \
	$(MV) $(PROTO_DIR)/$(PYTHON_VENDOR_PACKAGES)/_gv.so \
	    $(PROTO_DIR)/$(PYTHON_VENDOR_PACKAGES)/_gv.cpython-$(PYVER_SHORT).so ;

# Install the plugin configuration service
COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -D $(COMPONENT_DIR)/files/graphviz-configure-plugins $(PROTOLIBDIR)/svc/method/graphviz-configure-plugins ; \
	$(INSTALL) -D $(COMPONENT_DIR)/files/graphviz-configure-plugins.xml $(PROTOLIBDIR)/svc/manifest/application/graphviz/configure-plugins.xml ;

PKG_VARS += PHP_VERSION
PKG_VARS += PHPVER

# various build dependencies not detected automatically
REQUIRED_PACKAGES += runtime/tcl-8
REQUIRED_PACKAGES += web/php-$(PHPVER)
REQUIRED_PACKAGES += developer/golang

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GCC_RUNTIME_PKG)
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += image/library/librsvg
REQUIRED_PACKAGES += library/aalib
REQUIRED_PACKAGES += library/desktop/cairo
REQUIRED_PACKAGES += library/desktop/gdk-pixbuf
REQUIRED_PACKAGES += library/desktop/gtk3
REQUIRED_PACKAGES += library/desktop/pango
REQUIRED_PACKAGES += library/expat
REQUIRED_PACKAGES += library/gd
REQUIRED_PACKAGES += library/glib2
REQUIRED_PACKAGES += library/guile
REQUIRED_PACKAGES += library/libpoppler
REQUIRED_PACKAGES += library/libtool/libltdl
REQUIRED_PACKAGES += library/libwebp
REQUIRED_PACKAGES += library/math/gts
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += print/filter/ghostscript
REQUIRED_PACKAGES += runtime/lua
REQUIRED_PACKAGES += runtime/ruby-32
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
REQUIRED_PACKAGES += x11/library/libx11
REQUIRED_PACKAGES.perl += runtime/perl
REQUIRED_PACKAGES.python += runtime/python
