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
# Copyright 2011 EveryCity Ltd. All rights reserved.
# Copyright 2021 Andreas Wacknitz. All rights reserved.
#

BUILD_STYLE = pkg

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		build-essential
COMPONENT_VERSION =	23
COMPONENT_SUMMARY=	A meta-package that installs common development tools such as gcc
COMPONENT_CLASSIFICATION=	Meta Packages/Group Packages
COMPONENT_FMRI=	metapackages/build-essential

include $(WS_MAKE_RULES)/common.mk

# Auto-generated dependencies
REQUIRED_PACKAGES += $(CLANG_DEVELOPER_PKG)
REQUIRED_PACKAGES += developer/gcc-10
REQUIRED_PACKAGES += developer/gcc-14
REQUIRED_PACKAGES += runtime/java/openjdk21
REQUIRED_PACKAGES += shell/bash
