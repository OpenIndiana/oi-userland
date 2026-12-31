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
# Copyright (c) 2010, 2016, Oracle and/or its affiliates. All rights reserved.
#

#
# Common rules for components
#

# configure the unpacked source for building
COMPONENT_COPY_ACTION ?= \
	$(if $(filter none,$(CLONEY_MODE)),,$(ENV) \
		$(CLONEY_ARGS) $(CLONEY_MODE:%=CLONEY_MODE="%") \
		$(CLONEY) $(SOURCE_DIR) $(@D))

COMPONENT_CONFIGURE_ACTION ?= \
	cd $(@D)$(COMPONENT_SUBDIR:%=/%) ; $(ENV) $(CONFIGURE_ENV) \
		$(CONFIG_SHELL) \
		$(CONFIGURE_SCRIPT) $(CONFIGURE_OPTIONS)

$(BUILD_DIR)/%/.configured:	$(SOURCE_DIR)/.prep
	$(call check-prereqs,$(SOURCE_DIR)/.prep)
	$(RM) -r $(@D) ; $(MKDIR) $(@D)$(COMPONENT_SUBDIR:%=/%)
	$(COMPONENT_COPY_ACTION)
	$(COMPONENT_PRE_CONFIGURE_ACTION)
	$(COMPONENT_CONFIGURE_ACTION)
	$(COMPONENT_POST_CONFIGURE_ACTION)
	$(TOUCH) $@

# build the configured source
COMPONENT_BUILD_ACTION ?= \
	cd $(@D)$(COMPONENT_SUBDIR:%=/%) ; $(ENV) $(COMPONENT_BUILD_ENV) \
		$(COMPONENT_BUILD_CMD) $(COMPONENT_BUILD_ARGS) \
		$(COMPONENT_BUILD_TARGETS)

$(BUILD_DIR)/%/.built:	$(BUILD_DIR)/%/.configured
	$(call check-prereqs,$(BUILD_DIR)/%/.configured)
	$(COMPONENT_PRE_BUILD_ACTION)
	$(COMPONENT_BUILD_ACTION)
	$(COMPONENT_POST_BUILD_ACTION)
	$(TOUCH) $@

# install the built source into a prototype area
COMPONENT_INSTALL_ACTION ?= \
	cd $(@D)$(COMPONENT_SUBDIR:%=/%) ; $(ENV) $(COMPONENT_INSTALL_ENV) \
		$(COMPONENT_INSTALL_CMD) $(COMPONENT_INSTALL_ARGS) \
		$(COMPONENT_INSTALL_TARGETS)

# Convert absolute symlinks to minimal relative symlinks
INSTALLED_SYMLINKS = $$(cd $(PROTO_DIR) && $(FIND) . -type l | $(CUT) -c 3-)
COMPONENT_SYMLINKS_MANGLE_ACTION = \
	for l in $(INSTALLED_SYMLINKS) ; do \
		[ -L "$(PROTO_DIR)/$$l" ] || continue ; \
		t="$$($(READLINK) "$(PROTO_DIR)/$$l")" ; \
		[ "$${t\#/}" == "$$t" ] && continue ; \
		printf 'Mangle absolute symlink:\n  old: %s -> %s\n' "$$l" "$$t" ; \
		f="$$($(REALPATH) -mLs --relative-to="$(PROTO_DIR)" "$(PROTO_DIR)/$$l")" ; \
		t=$$( \
			cd "$(PROTO_DIR)/$$($(DIRNAME) "$$f")" ; \
			$(REALPATH) -mLs --relative-to="$(PROTO_DIR)" \
				--relative-base="$(PROTO_DIR)" "$$t" \
		) ; \
		while true ; do \
			t="$${t\#/}" ; \
			f1="$${f%%/*}" ; \
			t1="$${t%%/*}" ; \
			[ "$$f1" == "$$t1" ] || break ; \
			[ "$$f1" == "$$f" ] && break ; \
			f="$${f\#$${f1}/}" ; \
			t="$${t\#$${t1}}" ; \
		done ; \
		t="$$($(GSED) -e 's/[^/]*$$//' -e 's|[^/]\+|..|g' <<< "$$f")$${t:-.}" ; \
		t="$${t%/.}" ; \
		printf '  new: %s -> %s\n' "$$l" "$$t" ; \
		$(RM) "$(PROTO_DIR)/$$l" ; \
		$(SYMLINK) "$$t" "$(PROTO_DIR)/$$l" ; \
	done ;

$(BUILD_DIR)/%/.installed:	$(BUILD_DIR)/%/.built
	$(call check-prereqs,$(BUILD_DIR)/%/.built)
	$(COMPONENT_PRE_INSTALL_ACTION)
	$(COMPONENT_INSTALL_ACTION)
	$(COMPONENT_POST_INSTALL_ACTION)
	$(COMPONENT_SYMLINKS_MANGLE_ACTION)
	$(TOUCH) $@

# test the built source
COMPONENT_TEST_DEP +=	$(BUILD_DIR)/%/.built

$(BUILD_DIR)/%/.tested-and-compared:    $(COMPONENT_TEST_DEP)
	$(call check-prereqs,$(COMPONENT_TEST_DEP))
	$(RM) -r $(COMPONENT_TEST_BUILD_DIR)
	$(MKDIR) $(COMPONENT_TEST_BUILD_DIR)
	$(COMPONENT_PRE_TEST_ACTION)
	-(cd $(COMPONENT_TEST_DIR) ; \
		$(COMPONENT_TEST_ENV_CMD) $(COMPONENT_TEST_ENV) \
		$(COMPONENT_TEST_CMD) \
		$(COMPONENT_TEST_ARGS) $(COMPONENT_TEST_TARGETS)) \
		&> $(COMPONENT_TEST_OUTPUT)
	$(COMPONENT_POST_TEST_ACTION)
	$(COMPONENT_TEST_CREATE_TRANSFORMS)
	$(COMPONENT_TEST_PERFORM_TRANSFORM)
	$(COMPONENT_TEST_COMPARE)
	$(COMPONENT_TEST_CLEANUP)
	$(TOUCH) $@

$(BUILD_DIR)/%/.tested:    SHELLOPTS=pipefail
$(BUILD_DIR)/%/.tested:    $(COMPONENT_TEST_DEP)
	$(call check-prereqs,$(COMPONENT_TEST_DEP))
	$(RM) -r $(COMPONENT_TEST_BUILD_DIR)
	$(MKDIR) $(COMPONENT_TEST_BUILD_DIR)
	$(COMPONENT_PRE_TEST_ACTION)
	(cd $(COMPONENT_TEST_DIR) ; \
		$(COMPONENT_TEST_ENV_CMD) $(COMPONENT_TEST_ENV) \
		$(COMPONENT_TEST_CMD) \
		$(COMPONENT_TEST_ARGS) $(COMPONENT_TEST_TARGETS)) \
		|& $(TEE) $(COMPONENT_TEST_OUTPUT)
	$(COMPONENT_POST_TEST_ACTION)
	$(COMPONENT_TEST_CREATE_TRANSFORMS)
	$(COMPONENT_TEST_PERFORM_TRANSFORM)
	$(COMPONENT_TEST_CLEANUP)
	$(TOUCH) $@
