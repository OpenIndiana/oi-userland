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
#   $WS_TOOLS/python-integrate-project markdown2
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		markdown2
HUMAN_VERSION =			2.5.6
COMPONENT_SUMMARY =		A fast and complete Python implementation of Markdown
COMPONENT_PROJECT_URL =		https://github.com/trentm/python-markdown2
COMPONENT_ARCHIVE_HASH =	\
	sha256:44242359111d68fd6fc8bf9d04f4dc86f61937dcb70d248cd509228cb36e39bf
COMPONENT_LICENSE =		MIT
COMPONENT_LICENSE_FILE =	LICENSE.txt

# Python 3.9 is not supported by markdown2 >= 2.5.6
PYTHON_VERSIONS := $(filter-out 3.9,$(PYTHON_VERSIONS))

include $(WS_MAKE_RULES)/common.mk

# Testing needs to find the testlib module in the build directory
COMPONENT_TEST_ENV += PYTHONPATH=$(PROTOPYTHONVENDORDIR):$(COMPONENT_TEST_DIR)/test

# these lines could appear anywhere in the test output
COMPONENT_TEST_TRANSFORMS += "-e '/^WARNING:test:skipping/d'"

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += runtime/python
