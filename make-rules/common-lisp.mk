#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"). You may
# only use this file in accordance with the terms of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source. A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2015 Josef 'Jeff' Sipek <jeffpc@josefsipek.net>
#

#
# Rules to install a common lisp library package.
#
# To use these rules, set BUILD_STYLE to common-lisp and include
# $(WS_MAKE_RULES)/common.mk in your Makefile.
#
# Common lisp libraries are all source code.
#

INSTALL_DIR =	$(PROTOCLDIR)/source/$(COMPONENT_NAME)

# Configure
CLONEY_MODE = none
COMPONENT_CONFIGURE_ACTION = true

# Build
COMPONENT_BUILD_ACTION = true

# Install
COMPONENT_INSTALL_ACTION = \
	$(MKDIR) $(INSTALL_DIR) \
	&& $(CP) -a $(SOURCE_DIR)/* $(INSTALL_DIR) \
	&& $(MKDIR) $(PROTOCLDIR)/systems \
	&& $(RM) $(PROTOCLDIR)/systems/$(COMPONENT_NAME).asd \
	&& $(SYMLINK) ../source/$(COMPONENT_NAME)/$(COMPONENT_NAME).asd $(PROTOCLDIR)/systems/

# Test
COMPONENT_TEST_CMD = true

# Cleanup
clean::
	$(RM) -r $(BUILD_DIR) $(PROTO_DIR)

# Use common rules
USE_COMMON_RULES = yes
