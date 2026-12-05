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
#CFLAGS += -Wno-error=implicit-function-declaration

ECL= $(PROTO_DIR)/usr/bin/ecl

COMPONENT_PRE_CONFIGURE_ACTION= ( CLONEY_MODE=copy $(CLONEY) $(SOURCE_DIR) $(@D) )

# src/tests/Makefile.in setzt ECL=@prefix@/@bindir@/ecl, also den *installierten*
# ecl (/usr//usr/bin/ecl). Damit "gmake test" ohne vorherige Installation der
# neuen Version laeuft, wird hier das frisch gebaute Binary aus der Proto-Area
# eingesetzt (siehe COMPONENT_TEST_ENV weiter unten). Noetig ist:
#   1. ECL in build/tests/Makefile auf das Proto-Binary umstellen.
#   2. Ein ecl-config mit Proto-Pfaden bereitstellen. Das ecl-config der
#      Proto-Area enthaelt die Installationspfade (-I/usr/include,
#      -L/usr/lib/amd64); die Suite benutzt ecl-config, um ihre C-Dateien zu
#      bauen, und wuerde damit gegen die *installierte* libecl kompilieren.
#      Dann mischen sich zwei libecl.so-Versionen in einem Prozess -
#      Backtrace zeigte libecl.so.24.5.10'ecl_alloc_object aus einem
#      /tmp/*.fas, das eine cmp.fas aus dem 26.5.5-Verzeichnis lud, und die
#      Suite starb mit "Internal thread error in: pthread_getspecific()
#      failed. [2: No such file or directory]", noch bevor der erste Test lief.
# Eigenes Test-Transform statt USE_DEFAULT_TEST_TRANSFORMS: dessen Filter
# (-n -e /FAIL:/p ...) behaelt nur Zeilen mit "FAIL:" und wirft damit Testnamen
# und Fortsetzungszeilen weg - 256 der 269 Eintraege standen daraufhin als
# identisches "FAIL: (FUNCALL #'EQL" da. Das awk-Programm liefert eine Zeile pro
# fehlgeschlagenem Test: "<Testname>: FAIL: <vollstaendige Form>" (Fortsetzungen
# der Suite sind mit 9 Leerzeichen eingerueckt, "FAIL:" mit 3, Testname mit 1).
# Es maskiert zusaetzlich die Summenzeilen ("Pass:"/"Fail:" - deren Zahlen
# schwanken pro Lauf um 6) und verwirft die zwei sporadischen
# ACOSH-Behauptungen, sonst schlaegt der Vergleich laufweise fehl.
# NICHT ueber COMPONENT_TEST_TRANSFORMER/-TRANSFORMS geloest: die bauen in
# common-rules.mk nur mit "print" ein Shell-Skript, dabei gehen die Quots
# verloren ("Syntaxfehler beim unerwarteten Symbol"). Deshalb wird das
# Transform hier direkt ausgefuehrt; das generierte transform-64-results entfaellt.
COMPONENT_TEST_CREATE_TRANSFORMS = :
COMPONENT_TEST_PERFORM_TRANSFORM = /usr/bin/gawk -v srcdir=$(SOURCE_DIR) -v builddir=$(BUILD_DIR) -v protodir=$(PROTO_DIR) -v msrc=@SOURCE_DIR@ -v mbld=@BUILD_DIR@ -v mpro=@PROTO_DIR@ 'function trim(s) { sub(/^[ \t]+/, "", s); sub(/[ \t]+$$/, "", s); gsub(/[ \t][ \t]+/, " ", s); return s } function mask(s) { gsub(srcdir, msrc, s); gsub(builddir, mbld, s); gsub(protodir, mpro, s); return s } { if (buf != "" && $$0 ~ /^        /) { buf = buf " " trim($$0); next } if (buf != "") { print mask(buf); buf = "" } } indetail && /^ [A-Za-z0-9_.:*!+-]+:$$/ { testname = trim($$0); next } indetail && /^ +FAIL: \(.*ACOSH Z-(ABOVE|BELOW)\)/ { next } indetail && /^ +FAIL:/ { line = trim($$0); buf = (testname != "" ? testname " " : "") line; next } /^ *(Pass|Fail): [ 0-9]+ *\([ 0-9]+%\)/ { label = $$0; sub(/:.*/, "", label); print trim(label) ": <counts vary per run>"; next } /^ *Failure details:/ { indetail = 1; next } END { if (buf != "") print mask(buf) }' $(COMPONENT_TEST_OUTPUT) > $(COMPONENT_TEST_SNAPSHOT);

# ACHTUNG: alles in EINER Zeile mit ";" - mehrere COMPONENT_PRE_TEST_ACTION-Zeilen
# werden von make beim Expandieren aneinandergehaengt (sed bekam sonst die
# Argumente der naechsten Zeile: "Unbekannte Option fuer 's'").
COMPONENT_PRE_TEST_ACTION += $(GSED) -i "s|ECL=/usr//usr/bin/ecl|ECL=$(PROTO_DIR)/usr/bin/ecl|" $(BUILD_DIR)/$(MACH64)/build/tests/Makefile ; $(MKDIR) $(BUILD_DIR)/$(MACH64)/testbin ; $(GSED) -e "s|-I/usr/include|-I$(PROTO_DIR)/usr/include|" -e "s|-Wl,-R,/usr/lib/amd64|-Wl,-R,$(PROTOUSRLIBDIR64)|" -e "s|-L/usr/lib/amd64|-L$(PROTOUSRLIBDIR64)|" $(PROTOUSRBINDIR)/ecl-config > $(BUILD_DIR)/$(MACH64)/testbin/ecl-config ; $(CHMOD) 755 $(BUILD_DIR)/$(MACH64)/testbin/ecl-config

COMPONENT_POST_INSTALL_ACTION += $(RM) $(PROTO_DIR)/usr/share/info/dir ;

# Die Reihenfolge der FAIL-Zeilen aus der Testsuite ist von Lauf zu Lauf nicht
# identisch, deshalb vergleicht ein Diff sonst nur wegen der Sortierung.
# NICHT das Ergebnis selbst sortieren - test-64-results und results-all.master
# bleiben in der naturalen Reihenfolge der Suite (sonst ist die Datei als
# Protokoll unbrauchbar); stattdessen werden fuer den Diff beide Dateien
# sortiert. Bash-Prozessersatz, damit keine Zusatzdateien entstehen.
COMPONENT_TEST_COMPARE_CMD = $(SHELL) -c '$(GDIFF) -uNb <($(GSORT) "$$0") <($(GSORT) "$$1")'

# Das Harness ruft den Test mit "env -i" auf; ohne die Build-Umgebung (CC-Wrapper,
# LD_OPTIONS, PATH) brechen die Compilier-Tests der Suite ab. Also zuerst die
# Build-Umgebung, dann die ecl-Variablen von oben.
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
