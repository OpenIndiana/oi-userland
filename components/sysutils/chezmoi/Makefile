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
# Copyright 2021 Benjamin S. Osenbach
#

BUILD_STYLE= justmake
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME= chezmoi
COMPONENT_VERSION= 2.75.0
COMPONENT_REVISION= 1
COMPONENT_SUMMARY= Manage your dotfiles across multiple diverse machines, securely.
COMPONENT_PROJECT_URL= https://github.com/twpayne/chezmoi
COMPONENT_SRC= $(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE= $(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL= $(COMPONENT_PROJECT_URL)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH= sha256:1b38eb49c570f76bc9dee2acacac0bffa054d8adeb7939215bae018b8e918722
COMPONENT_FMRI= application/$(COMPONENT_NAME)
COMPONENT_CLASSIFICATION= Applications/System Utilities
COMPONENT_LICENSE= MIT
COMPONENT_LICENSE_FILE= LICENSE

TEST_TARGET= $(NO_TESTS)

# golang downloads modules readonly
clean::
	$(CHMOD) -Rf +w $(BUILD_DIR)

include $(WS_MAKE_RULES)/common.mk

DATE=$(shell date -u +%Y-%m-%d-T%TZ)

COMPONENT_BUILD_ENV += GOCACHE="$(@D)/.gocache"
COMPONENT_BUILD_ENV += GOPATH="$(@D)/.gopath"
# The default gccgo is unable to build chezmoi so force golang
COMPONENT_BUILD_ENV += GO=/usr/bin/go
COMPONENT_BUILD_ENV += GOOS="illumos"
COMPONENT_BUILD_ENV += PREFIX=/usr
COMPONENT_BUILD_ENV += VERSION="v$(COMPONENT_VERSION)"
COMPONENT_BUILD_ENV += DATE="'$(DATE)'"
COMPONENT_BUILD_ENV += BUILT_BY="oi-userland"

COMPONENT_INSTALL_ENV += GOCACHE="$(@D)/.gocache"
COMPONENT_INSTALL_ENV += GOPATH="$(@D)/.gopath"
# The default gccgo is unable to build chezmoi so force golang
COMPONENT_INSTALL_ENV += GO=/usr/bin/go
COMPONENT_INSTALL_ENV += GOOS="illumos"
COMPONENT_INSTALL_ENV += PREFIX=/usr
COMPONENT_INSTALL_ENV += VERSION="v$(COMPONENT_VERSION)"
COMPONENT_INSTALL_ENV += DATE="'$(DATE)'"
COMPONENT_INSTALL_ENV += BUILT_BY="oi-userland"

# Go doesn't like symbolic links, so copy the source directory
CLONEY_MODE = copy

# Build dependencies
REQUIRED_PACKAGES += developer/golang
REQUIRED_PACKAGES += developer/versioning/git

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
