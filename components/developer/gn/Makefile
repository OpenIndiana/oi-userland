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

BUILD_STYLE = ninja
USE_PARALLEL_BUILD = yes

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		gn
COMPONENT_VERSION=	0.2672
COMPONENT_SUMMARY=	GN - a meta-build system that generates build files for Ninja
COMPONENT_PROJECT_URL=	https://gn.googlesource.com/gn/
GIT_COMMIT_ID=		b81108519d9a556ae5a36f055214470d8cc7af11
COMPONENT_ARCHIVE_HASH=	sha256:9ca59220aac6ff699b813d04dd40fd8970a29c380e27e6fa5ad848409edbb8d6
# The source is a plain archive of the pinned commit above.  The SCM fetch
# macros are deliberately not used: the incremental build server selects
# every component that carries them for a rebuild on every run (see the
# "build them every run" rule in tools/bass-o-matic), and make-rules/
# prep-git.mk would rewrite this Makefile with the digest of whatever
# archive it managed to obtain.
#
# The archive comes from the OpenIndiana download cache because
# googlesource serves the +archive of a commit with a fresh gzip container
# on every request - the archive digest is not stable even though the
# extracted tree is byte-identical (verified with two downloads on
# 2026-12-25) - and userland-fetch refuses downloads without a hash.  The
# cached file is the git-archive-format archive of the pinned commit.  A
# version bump therefore needs the git-archive-format file of the new
# commit in the cache first; that format is deterministic (git 2.56.1
# reproduces the digest of the current commit).
COMPONENT_SRC=	$(COMPONENT_NAME)-$(COMPONENT_VERSION)-$(GIT_COMMIT_ID)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tar.gz
COMPONENT_ARCHIVE_URL=	https://dlc.openindiana.org/oi-userland/source-archives/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		developer/build/gn
COMPONENT_CLASSIFICATION=Development/Distribution Tools
COMPONENT_LICENSE=	BSD-3-Clause
COMPONENT_LICENSE_FILE=	LICENSE

include $(WS_MAKE_RULES)/common.mk

CXXFLAGS += -Wno-comment -Wno-nonnull -Wno-parentheses

COMPONENT_CONFIGURE_ACTION = \
	(cd $(SOURCE_DIR) && \
		$(ENV) $(COMPONENT_BUILD_ENV) \
		CXX+=AR="$(AR)" LD="$(CXX)" \
		CXXFLAGS+=LDFLAGS="$(LDFLAGS)" \
		$(PYTHON) build/gen.py --no-last-commit-position --no-static-libstdc++ --out-path=$(@D))

# Building from an archive without a .git directory prevents build/gen.py
# from running "git describe" and would emit a dummy "0 (UNKNOWN)" header.
# Generate last_commit_position.h explicitly so "gn --version" reports the
# actual revision.
COMPONENT_POST_CONFIGURE_ACTION += \
	pos="$(lastword $(subst ., ,$(COMPONENT_VERSION)))" ; \
	short_rev="$$(echo $(GIT_COMMIT_ID) | cut -c1-12)" ; \
	printf '\x23ifndef OUT_LAST_COMMIT_POSITION_H_\n\x23define OUT_LAST_COMMIT_POSITION_H_\n\x23define LAST_COMMIT_POSITION_NUM %s\n\x23define LAST_COMMIT_POSITION "%s (%s)"\n\x23endif\n' "$$pos" "$$pos" "$$short_rev" > $(@D)/last_commit_position.h ;

COMPONENT_BUILD_TARGETS = gn

# GN's generated build.ninja does not define an install target.
COMPONENT_INSTALL_ACTION = \
	$(INSTALL) -D $(@D)/gn $(PROTOUSRBINDIR)/gn ;

COMPONENT_PRE_TEST_ACTION += \
	$(ENV) $(COMPONENT_BUILD_ENV) $(NINJA) -C $(@D) gn_unittests ;
COMPONENT_TEST_CMD = $(@D)/gn_unittests
COMPONENT_TEST_TARGETS =

# Auto-generated dependencies
REQUIRED_PACKAGES += $(GXX_RUNTIME_PKG)
REQUIRED_PACKAGES += system/library
