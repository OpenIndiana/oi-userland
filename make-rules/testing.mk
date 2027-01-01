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
# Copyright 2027 Marcel Telka
#

#
# Common testing
#

#
# Set TESTING_NEEDS_XSERVER to a non-empty value to run tests with an X server.
#
TEST_REQUIRED_PACKAGES += $(if $(TESTING_NEEDS_XSERVER),x11/server/xvfb)
COMPONENT_PRE_TEST_ACTION += $(if $(TESTING_NEEDS_XSERVER), \
	$(RM) $(@D)/.xvfb-display ; \
	/usr/bin/Xvfb -displayfd 3 3> $(@D)/.xvfb-display & \
	echo $$! > $(@D)/.xvfb-pid && \
	SECONDS=0 && \
	while ((SECONDS < 60)) ; do \
		[[ -s $(@D)/.xvfb-display ]] && break ; \
		sleep 1 ; \
	done ; \
	[[ -s $(@D)/.xvfb-display ]] || exit 1 ; \
)
COMPONENT_TEST_ENV += $(if $(TESTING_NEEDS_XSERVER), \
	DISPLAY=:$$($(CAT) $(@D)/.xvfb-display) \
)
COMPONENT_POST_TEST_ACTION += $(if $(TESTING_NEEDS_XSERVER), \
	/usr/bin/kill $$($(CAT) $(@D)/.xvfb-pid) ; \
)

#
# Set TESTING_NEEDS_FONTCONFIG_CACHE to a non-empty value if you notice this
# (or similar) error:
#
# Fontconfig error: No writable cache directories
#         /var/cache/fontconfig
#         /.cache/fontconfig
#
COMPONENT_PRE_TEST_ACTION += $(if $(TESTING_NEEDS_FONTCONFIG_CACHE), \
	$(RM) -r "$(@D)/.xdg_cache_home" ; \
)
COMPONENT_TEST_ENV += $(if $(TESTING_NEEDS_FONTCONFIG_CACHE), \
	XDG_CACHE_HOME="$(@D)/.xdg_cache_home" \
)
