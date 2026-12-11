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
#   $WS_TOOLS/python-integrate-project python-ldap
#

BUILD_STYLE = pyproject
_CARGO_VENDOR = no
USE_COMMON_TEST_MASTER = no

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		python-ldap
HUMAN_VERSION =			3.4.8
COMPONENT_SUMMARY =		Python modules for implementing LDAP clients
COMPONENT_PROJECT_URL =		https://www.python-ldap.org/
COMPONENT_ARCHIVE_URL =		\
	https://files.pythonhosted.org/packages/1c/45/489fcf46984f916ef165cdc6a2a1f1ca01ab6f486d47169256ebe44bdd62/python_ldap-3.4.8.tar.gz
COMPONENT_ARCHIVE_HASH =	\
	sha256:18dc7460470c6ff64ed5c04ee21c56dbfee7ab433a53213ba91e407eea44c34c
COMPONENT_SRC = 		$(subst -,_,$(COMPONENT_NAME))-$(HUMAN_VERSION)
COMPONENT_LICENSE =		Python
COMPONENT_LICENSE_FILE =	LICENCE

TEST_STYLE = unittest
_CARGO_TOML_SUBDIR =

include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES += library/openldap
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES.python += library/python/pyasn1
REQUIRED_PACKAGES.python += library/python/pyasn1-modules
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += runtime/python
