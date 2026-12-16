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
# This file was automatically generated using the following command:
#   $WS_TOOLS/python-integrate-project pyparsing
#

BUILD_STYLE = pyproject
USE_COMMON_TEST_MASTER = no

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		pyparsing
HUMAN_VERSION =			3.3.4
COMPONENT_SUMMARY =		pyparsing - Classes and methods to define and execute parsing grammars
COMPONENT_PROJECT_URL =		https://github.com/pyparsing/pyparsing/
COMPONENT_ARCHIVE_HASH =	\
	sha256:dc235457bb2f8ec8dd7c902195634c4287a65c7a8cd616570a530538299fc260
COMPONENT_LICENSE =		MIT
COMPONENT_LICENSE_FILE =	LICENSE

include $(WS_MAKE_RULES)/common.mk

# https://github.com/pyparsing/pyparsing/issues/768
PYTEST_ADDOPTS += --deselect tests/test_diagram.py::TestRailroadDiagrams::test_kwargs_pass_thru_create_diagram

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/flit-core
REQUIRED_PACKAGES.python += runtime/python
TEST_REQUIRED_PACKAGES.python += library/python/jinja2
TEST_REQUIRED_PACKAGES.python += library/python/pytest
TEST_REQUIRED_PACKAGES.python += library/python/railroad-diagrams
