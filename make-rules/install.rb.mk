#
# CDDL HEADER START
#
# The contents of this file are subject to the terms of the
# Common Development and Distribution License (the "License").
# You may not use this file except in compliance with the License.
#
# You can obtain a copy of the license at usr/src/OPENSOLARIS.LICENSE
# or http://www.opensolaris.org/os/licensing.
# See the License for the specific language governing permissions
# and limitations under the License.
#
# When distributing Covered Code, include this CDDL HEADER in each
# file and include the License file at usr/src/OPENSOLARIS.LICENSE.
# If applicable, add the following below this CDDL HEADER, with the
# fields enclosed by brackets "[]" replaced with your own identifying
# information: Portions Copyright [yyyy] [name of copyright owner]
#
# CDDL HEADER END
#

#
# Copyright (c) 2013, 2014, Oracle and/or its affiliates. All rights reserved.
#

VENDOR_RUBY = /usr/ruby/$(RUBY_VERSION)/lib/ruby/vendor_ruby/$(RUBY_LIB_VERSION)

# default user executable binaries to /usr/bin
INSTALL_RB_BINDIR =	$(USRBINDIR)

# Configure
CLONEY_MODE =
COMPONENT_CONFIGURE_ACTION = true

# Build
# install.rb scripts do not have any concept of 'build' so make this a
# no-op
COMPONENT_BUILD_ACTION = true

# Install
COMPONENT_INSTALL_CMD = ./install.rb
COMPONENT_INSTALL_ARGS += --destdir=$(PROTO_DIR)
COMPONENT_INSTALL_ARGS += --ruby=$(RUBY)
COMPONENT_INSTALL_ARGS += --bindir=$(INSTALL_RB_BINDIR)
COMPONENT_INSTALL_ARGS += --sitelibdir=$(VENDOR_RUBY)
COMPONENT_INSTALL_ARGS += --mandir=$(USRSHAREMANDIR)
# this is needed to override the default set in shared-macros.mk
COMPONENT_INSTALL_TARGETS =

# Test
COMPONENT_TEST_CMD = true

# Cleanup
clean::
	$(RM) -r $(SOURCE_DIR) $(BUILD_DIR)

# Use common rules
USE_COMMON_RULES = yes
