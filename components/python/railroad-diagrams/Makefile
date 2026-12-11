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
#   $WS_TOOLS/python-integrate-project -d python/railroad-diagrams railroad_diagrams
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		railroad_diagrams
HUMAN_VERSION =			4.0.0
COMPONENT_SUMMARY =		Generate SVG and Unicode/ASCII text railroad syntax diagrams, like on JSON.org.
COMPONENT_PROJECT_URL =		https://github.com/tabatkins/railroad-diagrams
COMPONENT_ARCHIVE_HASH =	\
	sha256:5c7790b5e86f4cc3d128558cdf061576758b3c1478bbef597f3742a334026400
COMPONENT_LICENSE =		MIT
COMPONENT_LICENSE_FILE =	LICENSE

TEST_STYLE = pytest

# Python 3.9 is not supported by railroad-diagrams >= 4.0.0
PYTHON_VERSIONS := $(filter-out 3.9,$(PYTHON_VERSIONS))

include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/kdl-py
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += runtime/python
