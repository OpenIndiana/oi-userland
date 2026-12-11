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
include $(WS_MAKE_RULES)/common.mk

DATE=$(shell date -u +%Y-%m-%d-T%TZ)

# Upstream now builds with Go modules (go.mod, no vendor directory), so the
# GOPATH pointing into the source tree that older releases used is gone: the
# module cache must stay in its default location to be reusable.
#
# The build PATH starts with /usr/gcc/$(GCC_VERSION)/bin, and that directory
# contains the gccgo driver (self-report: "go version go1.18 gccgo"). It
# shadows the real toolchain in /usr/bin/go and cannot parse go.mod of current
# releases:
#   go: errors parsing go.mod:
#   .../go.mod:3: invalid go version '1.26.0': must match format 1.23
#   .../go.mod:5: unknown block type: tool
# The upstream Makefile uses GO?=go, so point it at the mediator link directly.
# The rules run the build under env -i, so HOME (and therefore the default Go
# module and build cache locations) is not inherited. Pass it through and name
# the module cache explicitly, otherwise go refuses to resolve the modules:
#   go: module cache not found: neither GOMODCACHE nor GOPATH is set
COMPONENT_BUILD_ENV += HOME="$(HOME)"
COMPONENT_BUILD_ENV += GOMODCACHE="$(HOME)/go/pkg/mod"
COMPONENT_BUILD_ENV += GO=/usr/bin/go
COMPONENT_BUILD_ENV += GOOS="illumos"
COMPONENT_BUILD_ENV += PREFIX=/usr
COMPONENT_BUILD_ENV += VERSION="v$(COMPONENT_VERSION)"
COMPONENT_BUILD_ENV += DATE="'$(DATE)'"
COMPONENT_BUILD_ENV += BUILT_BY="oi-userland"

COMPONENT_INSTALL_ENV += HOME="$(HOME)"
COMPONENT_INSTALL_ENV += GOMODCACHE="$(HOME)/go/pkg/mod"
COMPONENT_INSTALL_ENV += GO=/usr/bin/go
COMPONENT_INSTALL_ENV += GOOS="illumos"
COMPONENT_INSTALL_ENV += PREFIX=/usr
COMPONENT_INSTALL_ENV += VERSION="v$(COMPONENT_VERSION)"
COMPONENT_INSTALL_ENV += DATE="'$(DATE)'"
COMPONENT_INSTALL_ENV += BUILT_BY="oi-userland"

# Go doesn't like symbolic links, so copy the source directory
COMPONENT_COPY_ACTION= ( cp -rL $(SOURCE_DIR)/* $(@D) )

# Upstream Makefile doesn't create PROTO_DIR
COMPONENT_PRE_BUILD_ACTION= ( install -d "$(PROTO_DIR)/usr/bin" )

# Build dependencies
REQUIRED_PACKAGES += developer/golang
REQUIRED_PACKAGES += developer/versioning/git

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
