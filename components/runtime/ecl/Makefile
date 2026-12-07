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
# Copyright 2024 Andreas Wacknitz
#

USE_PARALLEL_BUILD= yes
include ../../../make-rules/shared-macros.mk

COMPONENT_NAME=		ecl
COMPONENT_VERSION=	26.5.5
COMPONENT_SUMMARY=	ecl - Embeddable Common-Lisp
COMPONENT_PROJECT_URL=	https://ecl.common-lisp.dev
COMPONENT_SRC=		$(COMPONENT_NAME)-$(COMPONENT_VERSION)
COMPONENT_ARCHIVE=	$(COMPONENT_SRC).tgz
COMPONENT_ARCHIVE_HASH=	sha256:a01a5bcda8c5b73e59dda3494fd13e5fec5db6aa1dad782c3cc3bb57f1633435
COMPONENT_ARCHIVE_URL=	https://common-lisp.net/project/ecl/static/files/release/$(COMPONENT_ARCHIVE)
COMPONENT_FMRI=		runtime/ecl
COMPONENT_CLASSIFICATION=	Development/Other Languages
COMPONENT_LICENSE=	LGPLv2.1+
COMPONENT_LICENSE_FILE=	COPYING

include $(WS_MAKE_RULES)/common.mk

GCC_VERSION= 13

# ECL probes "how many characters are pending in the FILE buffer" with a
# compile-only test (src/aclocal.m4, ECL_FILE_STRUCTURE):
#   AC_COMPILE_IFELSE([... if (__freadahead((f))) ...])
# illumos <stdio_ext.h> declares no __freadahead (libc.so.1 exports __fbufsize
# and __freadable, but no __freadahead).  gcc 14/15 turn the implicit
# declaration into an error, so the probe fails and ECL_FILE_CNT stays 0
# (correct).  gcc 13 only warns, the probe then "succeeds", config-internal.h
# defines
#   #define FILE_CNT(fp) (__freadahead((fp)))
# and linking ecl_min aborts with
#   Undefined symbol __freadahead  first referenced in libeclmin.a(strm_os.o)
# The result must therefore not depend on the gcc version used.
# ECL_FILE_STRUCTURE takes a preset value (if test -z "${ECL_FILE_CNT}"), so
# pin it to 0 here (= never define the FILECNT macro), which is what a build
# with gcc 14/15 produced as well.
CONFIGURE_ENV += ECL_FILE_CNT=0

ECL= $(PROTO_DIR)/usr/bin/ecl

COMPONENT_PRE_CONFIGURE_ACTION= ( CLONEY_MODE=copy $(CLONEY) $(SOURCE_DIR) $(@D) )

# src/tests/Makefile.in sets ECL=@prefix@/@bindir@/ecl, i.e. the *installed*
# ecl (/usr//usr/bin/ecl).  To make "gmake test" run without a prior install of
# the new version, the freshly built binary from the proto area is used here.
COMPONENT_TEST_CREATE_TRANSFORMS = :
COMPONENT_TEST_PERFORM_TRANSFORM = /usr/bin/gawk -v srcdir=$(SOURCE_DIR) -v builddir=$(BUILD_DIR) -v protodir=$(PROTO_DIR) -v msrc=@SOURCE_DIR@ -v mbld=@BUILD_DIR@ -v mpro=@PROTO_DIR@ 'function trim(s) { sub(/^[ \t]+/, "", s); sub(/[ \t]+$$/, "", s); gsub(/[ \t][ \t]+/, " ", s); return s } function mask(s) { gsub(srcdir, msrc, s); gsub(builddir, mbld, s); gsub(protodir, mpro, s); return s } { if (buf != "" && $$0 ~ /^        /) { buf = buf " " trim($$0); next } if (buf != "") { print mask(buf); buf = "" } } indetail && /^ [A-Za-z0-9_.:*!+-]+:$$/ { testname = trim($$0); next } indetail && /^ +FAIL: \(.*ACOSH Z-(ABOVE|BELOW)\)/ { next } indetail && /^ +FAIL:/ { line = trim($$0); buf = (testname != "" ? testname " " : "") line; next } /^ *(Pass|Fail): [ 0-9]+ *\([ 0-9]+%\)/ { label = $$0; sub(/:.*/, "", label); print trim(label) ": <counts vary per run>"; next } /^ *Failure details:/ { indetail = 1; next } END { if (buf != "") print mask(buf) }' $(COMPONENT_TEST_OUTPUT) > $(COMPONENT_TEST_SNAPSHOT);

# NOTE: all of this in ONE line joined by ";" - make concatenates several
# COMPONENT_PRE_TEST_ACTION lines when expanding, so sed used to receive the
# arguments of the next line ("unknown option to 's'").
COMPONENT_PRE_TEST_ACTION += $(GSED) -i "s|ECL=/usr//usr/bin/ecl|ECL=$(PROTO_DIR)/usr/bin/ecl|" $(BUILD_DIR)/$(MACH64)/build/tests/Makefile ; $(MKDIR) $(BUILD_DIR)/$(MACH64)/testbin ; $(GSED) -e "s|-I/usr/include|-I$(PROTO_DIR)/usr/include|" -e "s|-Wl,-R,/usr/lib/amd64|-Wl,-R,$(PROTOUSRLIBDIR64)|" -e "s|-L/usr/lib/amd64|-L$(PROTOUSRLIBDIR64)|" $(PROTOUSRBINDIR)/ecl-config > $(BUILD_DIR)/$(MACH64)/testbin/ecl-config ; $(CHMOD) 755 $(BUILD_DIR)/$(MACH64)/testbin/ecl-config

COMPONENT_POST_INSTALL_ACTION += $(RM) $(PROTO_DIR)/usr/share/info/dir ;

# The order of the FAIL lines emitted by the suite is not the same from run to
# run, so a plain diff would report differences only because of the ordering.
# Do NOT sort the result itself - test-64-results and results-all.master keep
# the natural order of the suite (otherwise the file is useless as a log);
# instead both files are sorted for the diff only.  Bash process substitution,
# so no extra files are created.
COMPONENT_TEST_COMPARE_CMD = $(SHELL) -c '$(GDIFF) -uNb <($(GSORT) "$$0") <($(GSORT) "$$1")'

# The harness calls the test with "env -i"; without the build environment (CC
# wrappers, LD_OPTIONS, PATH) the compile tests of the suite abort.  So set the
# build environment first, then the ecl variables above.
COMPONENT_TEST_ENV =	$(COMPONENT_BUILD_ENV)
COMPONENT_TEST_ENV += PATH=$(BUILD_DIR)/$(MACH64)/testbin:$(PROTOUSRBINDIR):$(PATH)
COMPONENT_TEST_ENV += LD_LIBRARY_PATH=$(PROTOUSRLIBDIR$(BITS))
COMPONENT_TEST_ENV += ECLDIR=$(PROTOUSRLIBDIR$(BITS))/$(COMPONENT_NAME)-$(HUMAN_VERSION)/
COMPONENT_TEST_ENV += TEST_IMAGE=$(PROTO_DIR)/usr/bin/ecl

PKG_MACROS += GCC_VERSION="$(GCC_VERSION)"

# Auto-generated dependencies
REQUIRED_PACKAGES += developer/gcc-13
REQUIRED_PACKAGES += library/gc
REQUIRED_PACKAGES += library/gmp
REQUIRED_PACKAGES += shell/ksh93
REQUIRED_PACKAGES += system/library
REQUIRED_PACKAGES += system/library/math
