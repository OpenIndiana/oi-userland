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
# This file was automatically generated using the following command:
#   $WS_TOOLS/perl-integrate-module Mail-SpamAssassin
#

BUILD_STYLE = makemaker

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		Mail-SpamAssassin
HUMAN_VERSION =			4.000003
COMPONENT_SUMMARY =		Apache SpamAssassin is an extensible email filter which is used to identify spam
COMPONENT_CPAN_AUTHOR =		GBECHIS
COMPONENT_ARCHIVE_HASH =	\
	sha256:b741c964bc2a821d887cb6e18ea50f1c97756b8e28b51b92ccb50f8dc17e46fd
COMPONENT_LICENSE =		Apache-2.0
COMPONENT_LICENSE_FILE =	LICENSE

# https://bz.apache.org/SpamAssassin/show_bug.cgi?id=8298
COMPONENT_SRC =			$(COMPONENT_NAME)-$(COMPONENT_VERSION)

include $(WS_MAKE_RULES)/common.mk

# see the PACKAGING file
CONFIGURE_OPTIONS += INSTALLDIRS=vendor
CONFIGURE_OPTIONS += CONTACT_ADDRESS=postmaster@example.com
CONFIGURE_OPTIONS += SYSCONFDIR=$(ETCDIR)
CONFIGURE_OPTIONS += DATADIR=$(USRSHAREDIR)/spamassassin
CONFIGURE_OPTIONS += LOCALSTATEDIR=$(VARDIR)/spamassassin
CONFIGURE_OPTIONS += ENABLE_SSL=yes
CONFIGURE_OPTIONS += CONFIGURE="\$$(PERL_BIN) spamc/configure.pl LDFLAGS=-L$(OPENSSL_LIBDIR) CFLAGS=-I$(OPENSSL_INCDIR)"
CONFIGURE_OPTIONS += < /dev/null

# install spamassassin
COMPONENT_POST_INSTALL_ACTION += \
	$(MKDIR) $(PROTO_DIR)/lib/svc/method ; \
	$(CP) $(COMPONENT_DIR)/files/spamassassin $(PROTO_DIR)/lib/svc/method ;
# install spamassassin.xml
COMPONENT_POST_INSTALL_ACTION += \
	$(MKDIR) $(PROTO_DIR)/lib/svc/manifest/network ; \
	$(CP) $(COMPONENT_DIR)/files/spamassassin.xml $(PROTO_DIR)/lib/svc/manifest/network ;

# Auto-generated dependencies
REQUIRED_PACKAGES += $(OPENSSL_PKG)
REQUIRED_PACKAGES += SUNWcs
REQUIRED_PACKAGES += library/zlib
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES.perl += library/perl-5/archive-tar
REQUIRED_PACKAGES.perl += library/perl-5/archive-zip
REQUIRED_PACKAGES.perl += library/perl-5/bsd-resource
REQUIRED_PACKAGES.perl += library/perl-5/db_file
REQUIRED_PACKAGES.perl += library/perl-5/dbd-sqlite
REQUIRED_PACKAGES.perl += library/perl-5/dbi
REQUIRED_PACKAGES.perl += library/perl-5/email-address-xs
REQUIRED_PACKAGES.perl += library/perl-5/encode-detect
REQUIRED_PACKAGES.perl += library/perl-5/extutils-makemaker
REQUIRED_PACKAGES.perl += library/perl-5/geo-ip
REQUIRED_PACKAGES.perl += library/perl-5/html-parser
REQUIRED_PACKAGES.perl += library/perl-5/io-compress
REQUIRED_PACKAGES.perl += library/perl-5/io-socket-ip
REQUIRED_PACKAGES.perl += library/perl-5/io-socket-ssl
REQUIRED_PACKAGES.perl += library/perl-5/io-zlib
REQUIRED_PACKAGES.perl += library/perl-5/ip-country
REQUIRED_PACKAGES.perl += library/perl-5/ip-country-db_file
REQUIRED_PACKAGES.perl += library/perl-5/libnet
REQUIRED_PACKAGES.perl += library/perl-5/lwp-protocol-https
REQUIRED_PACKAGES.perl += library/perl-5/mail-dkim
REQUIRED_PACKAGES.perl += library/perl-5/mail-dmarc
REQUIRED_PACKAGES.perl += library/perl-5/mail-spf
REQUIRED_PACKAGES.perl += library/perl-5/mime-base64
REQUIRED_PACKAGES.perl += library/perl-5/net-cidr-lite
REQUIRED_PACKAGES.perl += library/perl-5/net-dns
REQUIRED_PACKAGES.perl += library/perl-5/net-libidn
REQUIRED_PACKAGES.perl += library/perl-5/net-libidn2
REQUIRED_PACKAGES.perl += library/perl-5/net-patricia
REQUIRED_PACKAGES.perl += library/perl-5/netaddr-ip
REQUIRED_PACKAGES.perl += library/perl-5/pod-usage
REQUIRED_PACKAGES.perl += library/perl-5/razor2-client-agent
REQUIRED_PACKAGES.perl += library/perl-5/time-local
REQUIRED_PACKAGES.perl += runtime/perl
TEST_REQUIRED_PACKAGES.perl += library/perl-5/devel-cycle
TEST_REQUIRED_PACKAGES.perl += library/perl-5/net-dns
TEST_REQUIRED_PACKAGES.perl += library/perl-5/test-simple
TEST_REQUIRED_PACKAGES.perl += library/perl-5/text-diff
