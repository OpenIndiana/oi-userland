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
#   $WS_TOOLS/python-integrate-project -d python/python-sbom-backend python_sbom_backend
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		python_sbom_backend
HUMAN_VERSION =			0.1.2
COMPONENT_SUMMARY =		Add a software bill of materials to wheels built with your existing Python build backend.
COMPONENT_ARCHIVE_URL =		\
	https://github.com/tox-dev/python-sbom/archive/refs/tags/python-sbom-backend/$(HUMAN_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH =	\
	sha256:c4f075ba72ec060144a8bac1d283b98e155bda9fbaa301ec24b142a5e90e1d8c
COMPONENT_LICENSE =		MIT
COMPONENT_LICENSE_FILE =	LICENSE

# This component is required by following bootstrapped components so it must be
# bootstrapped too.
# - filelock (test bootstrap)
# - pyproject_api (test bootstrap)
# - tox (test bootstrap)
# - virtualenv (test bootstrap)
PYTHON_TEST_BOOTSTRAP = yes

# tox >= 4.64.7 is needed to test python-sbom-backend, but
# Python 3.9 is not supported by tox >= 4.31.0
PYTHON_VERSIONS := $(filter-out 3.9,$(PYTHON_VERSIONS))

# https://github.com/tox-dev/python-sbom/issues/58
COMPONENT_SRC =			python-sbom-python-sbom-backend-$(HUMAN_VERSION)
COMPONENT_SUBDIR =		python-sbom-backend

include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/flit-core
REQUIRED_PACKAGES.python += runtime/python
TEST_REQUIRED_PACKAGES.python += library/python/flit-core
TEST_REQUIRED_PACKAGES.python += library/python/pytest
TEST_REQUIRED_PACKAGES.python += library/python/pytest-mock
