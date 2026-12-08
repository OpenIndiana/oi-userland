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
#   $WS_TOOLS/python-integrate-project -d python/xmltodict-39 xmltodict
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		xmltodict
HUMAN_VERSION =			1.0.6
COMPONENT_REVISION =		1
COMPONENT_SUMMARY =		Makes working with XML feel like you are working with JSON
COMPONENT_PROJECT_URL =		https://github.com/martinblech/xmltodict
COMPONENT_ARCHIVE_HASH =	\
	sha256:396182a5be302c02b50e7bc0f82bc08e12b82c351454318813cc4f1ce2a61c39
COMPONENT_LICENSE =		MIT
COMPONENT_LICENSE_FILE =	LICENSE

TEST_STYLE = pytest

# xmltodict >= 1.1.0 requires Python >= 3.11
PYTHON_VERSIONS = 3.9

include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += runtime/python
