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
# Copyright 2015 Josef 'Jeff' Sipek <jeffpc@josefsipek.net>
#

BUILD_STYLE = common-lisp

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		drakma
COMPONENT_VERSION=	2.0.10
COMPONENT_PROJECT_URL=	https://edicl.github.io/drakma/
COMPONENT_FMRI=		library/common-lisp/drakma
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_HASH=	\
	sha256:8b8af08a60ee49851039579e52c6f49dff32e15b7e7f3a5fae08ea1053c219b3
COMPONENT_ARCHIVE_URL=	https://github.com/edicl/drakma/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_LICENSE=	BSD-2-Clause
COMPONENT_SUMMARY=	Drakma is a full-featured HTTP client implemented in Common Lisp.
COMPONENT_CLASSIFICATION=Development/Other Languages

include ../../../make-rules/common.mk

update-license-file: patch
	$(CAT) $(SOURCE_DIR)/drakma.asd \
		| $(GSED) -n -e '/^;;; Copyright/,/^;;; SOFTWARE/p' \
		| $(GSED) -e 's/^;;; //' > $(COMPONENT_LICENSE_FILE)

# Auto-generated dependencies
