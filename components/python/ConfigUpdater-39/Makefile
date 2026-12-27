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
#   $WS_TOOLS/python-integrate-project -d python/ConfigUpdater-39 ConfigUpdater
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		ConfigUpdater
HUMAN_VERSION =			3.2
COMPONENT_REVISION =		2
COMPONENT_SUMMARY =		Parser like ConfigParser but for updating configuration files
COMPONENT_PROJECT_URL =		https://github.com/pyscaffold/configupdater
COMPONENT_ARCHIVE_HASH =	\
	sha256:9fdac53831c1b062929bf398b649b87ca30e7f1a735f3fbf482072804106306b
COMPONENT_LICENSE =		MIT OR PSF-2.0
COMPONENT_LICENSE_FILE =	LICENSE.txt

# ConfigUpdater >= 4.0 requires Python >= 3.11
PYTHON_VERSIONS = 3.9

include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += library/python/setuptools-scm
REQUIRED_PACKAGES.python += library/python/wheel
REQUIRED_PACKAGES.python += runtime/python
TEST_REQUIRED_PACKAGES.python += library/python/certifi
TEST_REQUIRED_PACKAGES.python += library/python/pytest
