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
# Copyright 2026 Carsten Grzemba
#

BUILD_STYLE = pyproject
_CARGO_VENDOR = no
USE_COMMON_TEST_MASTER = no

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		argparse-manpage
HUMAN_VERSION =			4.8
COMPONENT_SUMMARY =		Build manual page from python's ArgumentParser object.
COMPONENT_PROJECT_URL =		https://github.com/praiskup/argparse-manpage
COMPONENT_ARCHIVE_URL =		\
	https://files.pythonhosted.org/packages/93/1d/7cad52af343d6445fdfff5dfc603259ea4404f9cd55e30f2d0699a3b2836/argparse_manpage-4.8.tar.gz
COMPONENT_ARCHIVE_HASH =	\
	sha256:d55ce1c246479ddd82871170a8cc543a6831bb68c87a298e47f0663a9330b74f
COMPONENT_SRC = $(subst -,_,$(COMPONENT_NAME))-$(HUMAN_VERSION)
COMPONENT_LICENSE =		Apache-2.0
COMPONENT_LICENSE_FILE =	LICENSE

TEST_STYLE = unittest
_CARGO_TOML_SUBDIR =

include $(WS_MAKE_RULES)/common.mk

COMPONENT_POST_INSTALL_ACTION += \
        for f in $(PROTOUSRSHAREMAN1DIR)/*.1 ; do \
                [[ -f $$f ]] || continue ; \
                for v in $(PYTHON_VERSIONS) ; do \
                        [[ "$$f" == "$${f%%$$v.1}" ]] || continue 2 ; \
                done ; \
                $(MV) $$f $${f%%.1}-$(PYTHON_VERSION).1 ; \
        done ;

# Replace Python version in man page file paths
GENERATE_EXTRA_SED += -e 's|\(usr/share/man/man.*-\)3\.[0-9]\{1,\}\(\.[0-9]\)|\1$$(PYVER)\2|'

TEST_REQUIREMENTS_EXTRAS += test
# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/packaging
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += library/python/tomli
REQUIRED_PACKAGES.python += runtime/python
