diff --git a/ldap/servers/slapd/ldaputil.c b/ldap/servers/slapd/ldaputil.c
index deb5d9b..ad62c4c 100644
--- a/ldap/servers/slapd/ldaputil.c
+++ b/ldap/servers/slapd/ldaputil.c
@@ -57,10 +57,9 @@
 #include <unistd.h>
 #include <pwd.h>
 #include <libgen.h>
+#include <krb5.h>
 #include <pk11func.h>
 #include "slap.h"
-#include "prtime.h"
-#include "prinrval.h"
 #include "snmp_collator.h"
 
 /* need mutex around ldap_initialize - see https://fedorahosted.org/389/ticket/348 */
