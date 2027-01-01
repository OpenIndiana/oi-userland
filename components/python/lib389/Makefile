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
#   $WS_TOOLS/python-integrate-project lib389
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		lib389
HUMAN_VERSION =			3.3.1
COMPONENT_SUMMARY =		A library for accessing, testing, and configuring the 389 Directory Server
COMPONENT_PROJECT_URL =		https://www.port389.org/docs/389ds/FAQ/upstream-test-framework.html
COMPONENT_ARCHIVE_HASH =	\
	sha256:f31895b991e08aa35e81bd6983093ef247630ae93914cd045a8c1972a4796551
COMPONENT_LICENSE =		GPL-3.0-only
COMPONENT_LICENSE_FILE =	LICENSE

TEST_STYLE = pytest

# PYTHON_VERSIONS := $(filter-out 3.14,$(PYTHON_VERSIONS))

include $(WS_MAKE_RULES)/common.mk

COMPONENT_PRE_INSTALL_ACTION += rm -f $(PROTOUSRLIBEXECDIR)/dirsrv/dscontainer;
COMPONENT_PRE_INSTALL_ACTION += rm -rf $(PROTOUSRSHAREMANDIR)/*;

PYTHON_SCRIPTS += usr/bin/dsconf
PYTHON_SCRIPTS += usr/bin/dscreate
PYTHON_SCRIPTS += usr/bin/dsctl
PYTHON_SCRIPTS += usr/bin/dsidm
PYTHON_SCRIPTS += usr/bin/openldap_to_ds

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/argcomplete
REQUIRED_PACKAGES.python += library/python/argparse-manpage
REQUIRED_PACKAGES.python += library/python/cryptography
REQUIRED_PACKAGES.python += library/python/distro
REQUIRED_PACKAGES.python += library/python/psutil
REQUIRED_PACKAGES.python += library/python/pyasn1
REQUIRED_PACKAGES.python += library/python/pyasn1-modules
REQUIRED_PACKAGES.python += library/python/python-ldap
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += runtime/python
