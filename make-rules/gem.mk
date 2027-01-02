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
# Copyright (c) 2014, 2016, Oracle and/or its affiliates. All rights reserved.
#

GEM=/usr/ruby/$(RUBY_VERSION)/bin/gem

VENDOR_GEM_DIR=/usr/ruby/$(RUBY_VERSION)/lib/ruby/vendor_ruby/gems/$(RUBY_LIB_VERSION)

# Name of the gem spec to use.  This will typically be
# <component_name>.gemspec
GEMSPEC=$(COMPONENT_NAME).gemspec

# Configure
CLONEY_MODE = copy
COMPONENT_CONFIGURE_ACTION = true

# Build
COMPONENT_BUILD_CMD = $(GEM) build
COMPONENT_BUILD_TARGETS += $(GEMSPEC)

# Install
COMPONENT_INSTALL_CMD = $(GEM) install
COMPONENT_INSTALL_ARGS += -V
COMPONENT_INSTALL_ARGS += --local
COMPONENT_INSTALL_ARGS += --force
COMPONENT_INSTALL_ARGS += --install-dir $(PROTO_DIR)/$(VENDOR_GEM_DIR)
COMPONENT_INSTALL_ARGS += --bindir $(PROTO_DIR)/$(VENDOR_GEM_DIR)/bin
# this is needed to override the default set in shared-macros.mk
COMPONENT_INSTALL_TARGETS =
COMPONENT_INSTALL_TARGETS += $(COMPONENT_NAME)

# Test
COMPONENT_TEST_TARGETS =

# Cleanup
clean::
	$(RM) -r $(SOURCE_DIR) $(BUILD_DIR)

USERLAND_REQUIRED_PACKAGES += runtime/ruby

# Use common rules
USE_COMMON_RULES = yes
