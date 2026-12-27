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
#   $WS_TOOLS/python-integrate-project -d python/ConfigUpdater configupdater
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		configupdater
HUMAN_VERSION =			4.2
COMPONENT_SUMMARY =		Parser like ConfigParser but for updating configuration files
COMPONENT_PROJECT_URL =		https://github.com/pyscaffold/configupdater
COMPONENT_ARCHIVE_HASH =	\
	sha256:b1ae72b09870365a00fc89068d233404ead65b9cf90b75ea2198408fe24b4a76
COMPONENT_LICENSE =		MIT OR PSF-2.0
COMPONENT_LICENSE_FILE =	LICENSE.txt

# Python 3.9 is not supported by ConfigUpdater >= 4.0
PYTHON_VERSIONS := $(filter-out 3.9,$(PYTHON_VERSIONS))

include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/hatch-vcs
REQUIRED_PACKAGES.python += library/python/hatchling
REQUIRED_PACKAGES.python += runtime/python
TEST_REQUIRED_PACKAGES.python += library/python/pytest
