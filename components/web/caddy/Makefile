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
# Copyright 2026 Till Wegmueller
#

BUILD_STYLE = justmake

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		caddy
COMPONENT_VERSION =		2.11.9
COMPONENT_SUMMARY =		Caddy - web server and reverse proxy with automatic HTTPS
COMPONENT_PROJECT_URL =		https://caddyserver.com/
COMPONENT_SRC =			$(COMPONENT_NAME)-$(COMPONENT_VERSION)
# The buildable artifact contains all dependencies, so no network access is
# needed for the build.
COMPONENT_ARCHIVE =		$(COMPONENT_NAME)_$(COMPONENT_VERSION)_buildable-artifact.tar.gz
COMPONENT_ARCHIVE_HASH =	\
	sha256:07fe00aefec10b60d33e26bddf73d522fdd6d7d48dd0bf125fbce3238ec867e7
COMPONENT_ARCHIVE_URL =		\
	https://github.com/caddyserver/caddy/releases/download/v$(COMPONENT_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI =		web/server/caddy
COMPONENT_CLASSIFICATION =	Web Services/Application and Web Servers
COMPONENT_LICENSE =		Apache-2.0
COMPONENT_LICENSE_FILE =	LICENSE

# The archive has no top-level directory
UNPACK_ARGS = -r $(SOURCE_DIR)

# There is no test suite in the archive
TEST_TARGET = $(NO_TESTS)

include $(WS_MAKE_RULES)/common.mk

# Go doesn't like symbolic links, so copy the source directory
CLONEY_MODE = copy

GO = /usr/bin/go
GO_LDFLAGS = -X github.com/caddyserver/caddy/v2.CustomVersion=v$(COMPONENT_VERSION)

COMPONENT_BUILD_ENV += GOCACHE="$(@D)/.gocache"
COMPONENT_BUILD_ENV += GOPATH="$(@D)/.gopath"
COMPONENT_BUILD_ENV += GOFLAGS="-mod=vendor -trimpath -buildvcs=false"
COMPONENT_BUILD_ENV += GOPROXY=off
COMPONENT_BUILD_ENV += GOTOOLCHAIN=local

COMPONENT_BUILD_ACTION = \
	cd $(@D) && $(ENV) $(COMPONENT_BUILD_ENV) \
	$(GO) build $(if $(PARALLEL_JOBS),-p $(PARALLEL_JOBS)) -ldflags "$(GO_LDFLAGS)" -o caddy .

SHAREDIR = $(PROTO_DIR)/usr/share

COMPONENT_INSTALL_ACTION = \
	cd $(@D) && \
	$(INSTALL) -D -m 0755 caddy $(PROTOUSRBINDIR)/caddy && \
	$(MKDIR) $(PROTOUSRSHAREMANDIR)/man8 \
		$(SHAREDIR)/bash-completion/completions \
		$(SHAREDIR)/fish/vendor_completions.d \
		$(SHAREDIR)/zsh/site-functions && \
	export HOME=$(@D) && \
	./caddy manpage --directory $(PROTOUSRSHAREMANDIR)/man8 && \
	./caddy completion bash > $(SHAREDIR)/bash-completion/completions/caddy && \
	./caddy completion fish > $(SHAREDIR)/fish/vendor_completions.d/caddy.fish && \
	./caddy completion zsh > $(SHAREDIR)/zsh/site-functions/_caddy

# Build dependencies
REQUIRED_PACKAGES += developer/golang

# Auto-generated dependencies
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
