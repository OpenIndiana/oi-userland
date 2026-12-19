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
# Copyright 2026 Udo Siewert
#

BUILD_STYLE= justmake
include ../../../make-rules/shared-macros.mk

# Follow Microsoft's upstream naming convention for TypeScript 7+:
# the unversioned "typescript" package provides the current native Go
# compiler as /usr/bin/tsc, while legacy <= 6.x API consumers are served
# by a separate compatibility package (e.g. typescript-6 / tsc6).
COMPONENT_NAME=		typescript
COMPONENT_VERSION=	7.1.2
COMPONENT_SUMMARY=	TypeScript - typed superset of JavaScript (native compiler and language server)
COMPONENT_PROJECT_URL=	https://github.com/microsoft/TypeScript
COMPONENT_SRC=		TypeScript-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_NAME)-$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_URL=	$(COMPONENT_PROJECT_URL)/archive/refs/tags/v$(COMPONENT_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH=	sha256:d6b2903e9ba50144a3d5580bdc9d59e80f0a0534574f4afee94088574b727fca
COMPONENT_FMRI=		developer/typescript
COMPONENT_CLASSIFICATION=	Development/Other Languages
COMPONENT_LICENSE=	Apache-2.0
COMPONENT_LICENSE_FILE=	LICENSE.txt

# Go downloads modules read-only
clean::
	-$(CHMOD) -R u+w $(BUILD_DIR)

include $(WS_MAKE_RULES)/common.mk

# The Go module lives in the tsc/ subdirectory
COMPONENT_SUBDIR= tsc

# Go requires TypeScript 7.x to be built with Go >= 1.27
GO= /usr/lib/golang/1.27/bin/go

# Go does not like symbolic links, so copy the source directory
CLONEY_MODE= copy

COMPONENT_BUILD_ENV += PATH="$(dir $(GO)):/usr/gnu/bin:/usr/bin"
COMPONENT_BUILD_ENV += GOCACHE="$(@D)/.gocache"
COMPONENT_BUILD_ENV += GOPATH="$(@D)/.gopath"
COMPONENT_BUILD_ENV += GOWORK=off
COMPONENT_BUILD_ENV += GOTOOLCHAIN=local
COMPONENT_BUILD_ENV += CGO_ENABLED=0
COMPONENT_BUILD_ENV += HOME="$(@D)"

# Same flags as upstream's release build (Herebyfile.mjs); the standard
# library .d.ts files are embedded into the binary.
COMPONENT_BUILD_CMD= $(GO) build
COMPONENT_BUILD_ARGS += -trimpath
COMPONENT_BUILD_ARGS += -ldflags="-s -w -X github.com/microsoft/TypeScript/tsc/internal/core.version=$(COMPONENT_VERSION)"
COMPONENT_BUILD_ARGS += -o tsc
COMPONENT_BUILD_TARGETS= ./cmd/tsc

# Upstream provides no install target
COMPONENT_INSTALL_CMD= $(INSTALL) -D
COMPONENT_INSTALL_ARGS= -m 0555
COMPONENT_INSTALL_TARGETS= tsc $(PROTOUSRBINDIR)/tsc

# Run the upstream unit tests.  Skipped tests:
# - TestGetTokenAtPosition, TestGetTouchingPropertyName, TestFindPrecedingToken
#   and TestFindNextToken need the JavaScript TypeScript package (npm) to
#   compare against.
# - TestWatcher_CreateChangeDelete and TestWatcher_RealBackend_MissingThenCreate
#   need the native file watcher, which upstream does not implement for illumos.
COMPONENT_TEST_ENV += PATH="$(dir $(GO)):/usr/gnu/bin:/usr/bin"
COMPONENT_TEST_ENV += GOCACHE="$(@D)/.gocache"
COMPONENT_TEST_ENV += GOPATH="$(@D)/.gopath"
COMPONENT_TEST_ENV += GOWORK=off
COMPONENT_TEST_ENV += GOTOOLCHAIN=local
COMPONENT_TEST_ENV += CGO_ENABLED=0
COMPONENT_TEST_ENV += HOME="$(@D)"
COMPONENT_TEST_CMD= $(GO) test
COMPONENT_TEST_ARGS += -count=1 -p 4
COMPONENT_TEST_ARGS += -skip "^(TestGetTokenAtPosition|TestGetTouchingPropertyName|TestFindPrecedingToken|TestFindNextToken|TestWatcher_CreateChangeDelete|TestWatcher_RealBackend_MissingThenCreate)$$"
COMPONENT_TEST_TARGETS= ./internal/...
# Drop the timings and module download lines
COMPONENT_TEST_TRANSFORMS += "-e 's/\t[0-9.]*s\( \[no tests to run\]\)\{0,1\}\$$/\1/'"
COMPONENT_TEST_TRANSFORMS += "-e '/^go: downloading /d'"

# Build dependencies
REQUIRED_PACKAGES += developer/golang-127

# Auto-generated dependencies
REQUIRED_PACKAGES += system/library
