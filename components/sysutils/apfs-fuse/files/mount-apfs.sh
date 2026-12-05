#!/bin/sh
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
# Copyright 2026 isoriano1968
#

#
# /usr/lib/fs/apfs/mount: mount(8) back end for `mount -F apfs`, as HAL's
# hal-storage-mount runs it for volumes libfstyp identifies as "apfs".
#
#	mount -F apfs [-r] [-m] [-O] [-o options] special mount_point
#
# Always read-only (apfs-fuse cannot write).  allow_other, because the
# mount is made by root on behalf of the desktop user.  apfs-fuse
# options (vol=N, uid=N, gid=N, blksize=N) pass through; generic ones it
# does not know are dropped: rw, ro (apfs-fuse adds ro itself), m, O.  An
# encrypted volume needs its password: mount it from a terminal with
# apfs-fuse(1), which prompts for it; here stdin is /dev/null so a mount
# without a terminal fails instead of waiting.
#

PATH=/usr/bin:/usr/sbin
export PATH

usage() {
	echo "Usage: mount -F apfs [-r] [-o options] special mount_point" >&2
	exit 33
}

opts=""
while getopts "rmOqo:" c; do
	case $c in
	o)	opts="$OPTARG" ;;
	r|m|O|q) ;;
	*)	usage ;;
	esac
done
shift `expr $OPTIND - 1`
[ $# -eq 2 ] || usage
special="$1"
mountp="$2"

fuseopts="allow_other"
oldifs="$IFS"
IFS=,
for o in $opts; do
	case "$o" in
	""|rw|ro|m|O|allow_other|pass=*) ;;
	*)	fuseopts="$fuseopts,$o" ;;
	esac
done
IFS="$oldifs"

exec /usr/bin/apfs-fuse -o "$fuseopts" "$special" "$mountp" </dev/null
