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
#   $WS_TOOLS/python-integrate-project -d python/kdl-py kdl_py
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		kdl_py
HUMAN_VERSION =			1.5.1
COMPONENT_SUMMARY =		A parser for the KDL language.
COMPONENT_PROJECT_URL =		https://github.com/tabatkins/kdlpy/
COMPONENT_ARCHIVE_HASH =	\
	sha256:6f24caeb3fa37ede08a7969cd49b015ae6ed52d65029f626ca01c8e359391105
COMPONENT_LICENSE =		MIT
COMPONENT_LICENSE_FILE =	LICENSE

TEST_STYLE = pytest

# Python 3.9 is not supported by kdl-py >= 1.4.0
PYTHON_VERSIONS := $(filter-out 3.9,$(PYTHON_VERSIONS))

include $(WS_MAKE_RULES)/common.mk

# https://github.com/tabatkins/kdlpy/issues/17
PYTEST_ADDOPTS += --deselect tests/test_kdl1.py::test_v1_upstream_corpus_present
PYTEST_ADDOPTS += --deselect tests/test_upstream.py::test_upstream_corpus_present

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += runtime/python
