/*
 * This file and its contents are supplied under the terms of the
 * Common Development and Distribution License ("CDDL"), version 1.0.
 * You may only use this file in accordance with the terms of version
 * 1.0 of the CDDL.
 *
 * A full copy of the text of the CDDL should have accompanied this
 * source.  A copy of the CDDL is also available via the Internet at
 * http://www.illumos.org/license/CDDL.
 */

/*
 * Copyright 2026 isoriano1968
 */

/*
 * libfstyp module for APFS containers, installed as
 * /usr/lib/fs/apfs/fstyp.so.1 so that the type is called "apfs", the name
 * `mount -F apfs` (system/file-system/apfs-fuse) needs.  With it HAL's
 * hald-probe-volume identifies APFS partitions and rmvolmgr / the desktop
 * mount them read-only through apfs-fuse like any other removable volume.
 *
 * Self-contained and read-only.  It checks the container superblock
 * (NXSB) in block 0, then looks for the newest valid superblock in the
 * checkpoint descriptor area, follows the container object map to the
 * superblock of the first volume (APSB), the one apfs-fuse mounts by
 * default, and reports its name, UUID and whether it is encrypted.  Every
 * object it uses is checked (Fletcher-64 checksum, type, magic); when one
 * does not check out the container is still identified, only without a
 * label.  Layout from Apple's "Apple File System Reference".
 */

#include <sys/types.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <unistd.h>
#include <libnvpair.h>
#include <libfstyp_module.h>

#define	APFS_MIN_BLOCK		4096U
#define	APFS_MAX_BLOCK		65536U
#define	APFS_MAX_XP_BLOCKS	8192U

/* obj_phys_t */
#define	O_CKSUM			0
#define	O_OID			8
#define	O_XID			16
#define	O_TYPE			24
#define	O_SUBTYPE		28
#define	OBJECT_TYPE_MASK	0x0000ffffU
#define	OBJECT_TYPE_NX_SUPERBLOCK	0x0001U
#define	OBJECT_TYPE_BTREE	0x0002U
#define	OBJECT_TYPE_BTREE_NODE	0x0003U
#define	OBJECT_TYPE_OMAP	0x000bU
#define	OBJECT_TYPE_FS		0x000dU

/* nx_superblock_t */
#define	NX_MAGIC		32
#define	NX_BLOCK_SIZE		36
#define	NX_BLOCK_COUNT		40
#define	NX_UUID			72
#define	NX_XP_DESC_BLOCKS	104
#define	NX_XP_DESC_BASE		112
#define	NX_OMAP_OID		160
#define	NX_MAX_FILE_SYSTEMS	180
#define	NX_FS_OID		184
#define	NX_MAGIC_VALUE		0x4253584eU	/* "NXSB" */

/* omap_phys_t */
#define	OM_TREE_OID		48

/* btree_node_phys_t */
#define	BTN_FLAGS		32
#define	BTN_LEVEL		34
#define	BTN_NKEYS		36
#define	BTN_TABLE_SPACE_OFF	40
#define	BTN_TABLE_SPACE_LEN	42
#define	BTN_DATA		56
#define	BTNODE_ROOT		0x0001U
#define	BTNODE_LEAF		0x0002U
#define	BTNODE_FIXED_KV_SIZE	0x0004U
#define	BTREE_INFO_SIZE		40
#define	OMAP_KEY_SIZE		16
#define	OMAP_VAL_SIZE		16
#define	OMAP_VAL_DELETED	0x00000001U
#define	OMAP_VAL_ENCRYPTED	0x00000002U
#define	OMAP_MAX_DEPTH		8

/* apfs_superblock_t */
#define	APFS_MAGIC		32
#define	APFS_FS_INDEX		36
#define	APFS_VOL_UUID		240
#define	APFS_FS_FLAGS		264
#define	APFS_VOLNAME		704
#define	APFS_VOLNAME_LEN	256
#define	APFS_MAGIC_VALUE	0x42535041U	/* "APSB" */
#define	APFS_FS_UNENCRYPTED	0x00000001U

struct fstyp_apfs {
	int		fd;
	off64_t		offset;
	nvlist_t	*attr;

	uint32_t	block_size;
	uint64_t	block_count;
	uint8_t		*nx;		/* newest valid container superblock */
	uint64_t	nx_xid;

	char		label[APFS_VOLNAME_LEN + 1];
	int		have_volume;
	uint8_t		vol_uuid[16];
	int		encrypted;
	uint32_t	nvolumes;
};

static uint16_t
le16(const uint8_t *p)
{
	return ((uint16_t)(p[0] | (p[1] << 8)));
}

static uint32_t
le32(const uint8_t *p)
{
	return ((uint32_t)p[0] | ((uint32_t)p[1] << 8) |
	    ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24));
}

static uint64_t
le64(const uint8_t *p)
{
	return ((uint64_t)le32(p) | ((uint64_t)le32(p + 4) << 32));
}

static int
read_block(struct fstyp_apfs *h, uint64_t paddr, uint8_t *buf)
{
	ssize_t n;

	if (paddr == 0 || paddr >= h->block_count)
		return (-1);
	n = pread64(h->fd, buf, h->block_size,
	    h->offset + (off64_t)paddr * h->block_size);
	return (n == (ssize_t)h->block_size ? 0 : -1);
}

/* Fletcher-64 over the object, as in the APFS reference */
static int
obj_valid(const uint8_t *o, uint32_t size)
{
	uint64_t sum1 = 0, sum2 = 0, c1, c2;
	const uint64_t mod = 0xffffffffULL;
	uint32_t i;

	for (i = 8; i < size; i += 4) {
		sum1 = (sum1 + le32(o + i)) % mod;
		sum2 = (sum2 + sum1) % mod;
	}
	c1 = mod - ((sum1 + sum2) % mod);
	c2 = mod - ((sum1 + c1) % mod);
	return (((c2 << 32) | c1) == le64(o + O_CKSUM));
}

static int
obj_is(const uint8_t *o, uint32_t size, uint32_t type)
{
	return (obj_valid(o, size) &&
	    (le32(o + O_TYPE) & OBJECT_TYPE_MASK) == type);
}

/*
 * Newest valid container superblock in a contiguous checkpoint descriptor
 * area; block 0 holds a copy that may be older.  A non-contiguous area
 * (B-tree mapped) is rare: then block 0 is used.
 */
static void
find_newest_nx(struct fstyp_apfs *h, const uint8_t *nx0)
{
	uint32_t xp_blocks = le32(nx0 + NX_XP_DESC_BLOCKS);
	uint64_t xp_base = le64(nx0 + NX_XP_DESC_BASE);
	uint8_t *b;
	uint32_t i;

	(void) memcpy(h->nx, nx0, h->block_size);
	h->nx_xid = obj_valid(nx0, h->block_size) ? le64(nx0 + O_XID) : 0;

	if ((xp_blocks & 0x80000000U) != 0 || xp_blocks == 0 ||
	    xp_blocks > APFS_MAX_XP_BLOCKS)
		return;
	if ((b = malloc(h->block_size)) == NULL)
		return;
	for (i = 0; i < xp_blocks; i++) {
		if (read_block(h, xp_base + i, b) != 0)
			break;
		if (le32(b + NX_MAGIC) != NX_MAGIC_VALUE ||
		    le32(b + NX_BLOCK_SIZE) != h->block_size ||
		    !obj_is(b, h->block_size, OBJECT_TYPE_NX_SUPERBLOCK))
			continue;
		if (le64(b + O_XID) > h->nx_xid) {
			h->nx_xid = le64(b + O_XID);
			(void) memcpy(h->nx, b, h->block_size);
		}
	}
	free(b);
}

/*
 * Look up a virtual object in the container object map (fixed-size
 * omap_key_t/omap_val_t B-tree): physical address of the newest version
 * with xid <= the checkpoint's, 0 if none.
 */
static uint64_t
omap_lookup(struct fstyp_apfs *h, uint8_t *node, uint64_t oid,
    uint32_t *flagsp)
{
	uint64_t omap = le64(h->nx + NX_OMAP_OID);
	uint64_t paddr;
	int depth;

	if (read_block(h, omap, node) != 0 ||
	    !obj_is(node, h->block_size, OBJECT_TYPE_OMAP))
		return (0);
	paddr = le64(node + OM_TREE_OID);

	for (depth = 0; depth < OMAP_MAX_DEPTH; depth++) {
		uint16_t flags, level;
		uint32_t nkeys, i, toc, keys, vals;
		uint64_t best = 0, best_xid = 0, child = 0;
		uint32_t best_flags = 0;
		int found = 0;

		if (read_block(h, paddr, node) != 0)
			return (0);
		if (!obj_is(node, h->block_size, OBJECT_TYPE_BTREE) &&
		    !obj_is(node, h->block_size, OBJECT_TYPE_BTREE_NODE))
			return (0);
		flags = le16(node + BTN_FLAGS);
		level = le16(node + BTN_LEVEL);
		nkeys = le32(node + BTN_NKEYS);
		if ((flags & BTNODE_FIXED_KV_SIZE) == 0)
			return (0);
		toc = BTN_DATA + le16(node + BTN_TABLE_SPACE_OFF);
		keys = toc + le16(node + BTN_TABLE_SPACE_LEN);
		vals = h->block_size -
		    ((flags & BTNODE_ROOT) != 0 ? BTREE_INFO_SIZE : 0);
		if (keys > vals || toc + 4 * nkeys > keys)
			return (0);

		for (i = 0; i < nkeys; i++) {
			uint32_t k = keys + le16(node + toc + 4 * i);
			uint32_t v = le16(node + toc + 4 * i + 2);
			uint64_t koid, kxid;

			if (k + OMAP_KEY_SIZE > vals || v > vals - keys)
				return (0);
			v = vals - v;
			koid = le64(node + k);
			kxid = le64(node + k + 8);
			if (level > 0) {
				/* index node: last key <= (oid, xid) */
				if (koid < oid ||
				    (koid == oid && kxid <= h->nx_xid)) {
					if (v + 8 > vals)
						return (0);
					child = le64(node + v);
					found = 1;
				}
				continue;
			}
			if (koid != oid || kxid > h->nx_xid ||
			    kxid < best_xid || v + OMAP_VAL_SIZE > vals)
				continue;
			best_xid = kxid;
			best_flags = le32(node + v);
			best = le64(node + v + 8);
		}
		if (level == 0) {
			if (best == 0 || (best_flags & OMAP_VAL_DELETED) != 0)
				return (0);
			*flagsp = best_flags;
			return (best);
		}
		if (!found)
			return (0);
		paddr = child;
	}
	return (0);
}

/* Name, UUID and encryption of the first volume, as apfs-fuse mounts it */
static void
read_first_volume(struct fstyp_apfs *h)
{
	uint32_t max_fs = le32(h->nx + NX_MAX_FILE_SYSTEMS);
	uint64_t oid = 0, paddr;
	uint32_t flags = 0, i;
	uint8_t *b;

	if (max_fs > 100)
		max_fs = 100;
	for (i = 0; i < max_fs; i++) {
		uint64_t o = le64(h->nx + NX_FS_OID + 8 * i);

		if (o == 0)
			continue;
		if (oid == 0)
			oid = o;
		h->nvolumes++;
	}
	if (oid == 0 || (b = malloc(h->block_size)) == NULL)
		return;
	paddr = omap_lookup(h, b, oid, &flags);
	if (paddr != 0 && (flags & OMAP_VAL_ENCRYPTED) == 0 &&
	    read_block(h, paddr, b) == 0 &&
	    obj_is(b, h->block_size, OBJECT_TYPE_FS) &&
	    le32(b + APFS_MAGIC) == APFS_MAGIC_VALUE) {
		(void) memcpy(h->label, b + APFS_VOLNAME, APFS_VOLNAME_LEN);
		h->label[APFS_VOLNAME_LEN] = '\0';
		(void) memcpy(h->vol_uuid, b + APFS_VOL_UUID, 16);
		h->encrypted =
		    (le64(b + APFS_FS_FLAGS) & APFS_FS_UNENCRYPTED) == 0;
		h->have_volume = 1;
	}
	free(b);
}

static void
uuid_str(const uint8_t *u, char *buf, size_t len)
{
	(void) snprintf(buf, len,
	    "%02X%02X%02X%02X-%02X%02X-%02X%02X-%02X%02X-"
	    "%02X%02X%02X%02X%02X%02X",
	    u[0], u[1], u[2], u[3], u[4], u[5], u[6], u[7],
	    u[8], u[9], u[10], u[11], u[12], u[13], u[14], u[15]);
}

int
fstyp_mod_init(int fd, off64_t offset, fstyp_mod_handle_t *handle)
{
	struct fstyp_apfs *h;

	if ((h = calloc(1, sizeof (struct fstyp_apfs))) == NULL)
		return (FSTYP_ERR_NOMEM);
	h->fd = fd;
	h->offset = offset;
	*handle = (fstyp_mod_handle_t)h;
	return (0);
}

void
fstyp_mod_fini(fstyp_mod_handle_t handle)
{
	struct fstyp_apfs *h = (struct fstyp_apfs *)handle;

	if (h->attr != NULL)
		nvlist_free(h->attr);
	free(h->nx);
	free(h);
}

int
fstyp_mod_ident(fstyp_mod_handle_t handle)
{
	struct fstyp_apfs *h = (struct fstyp_apfs *)handle;
	uint8_t *b;
	uint32_t bs;

	if ((b = malloc(APFS_MIN_BLOCK)) == NULL)
		return (FSTYP_ERR_NOMEM);
	if (pread64(h->fd, b, APFS_MIN_BLOCK, h->offset) != APFS_MIN_BLOCK) {
		free(b);
		return (FSTYP_ERR_IO);
	}
	bs = le32(b + NX_BLOCK_SIZE);
	if (le32(b + NX_MAGIC) != NX_MAGIC_VALUE ||
	    (le32(b + O_TYPE) & OBJECT_TYPE_MASK) !=
	    OBJECT_TYPE_NX_SUPERBLOCK ||
	    bs < APFS_MIN_BLOCK || bs > APFS_MAX_BLOCK ||
	    (bs & (bs - 1)) != 0 || le64(b + NX_BLOCK_COUNT) == 0) {
		free(b);
		return (FSTYP_ERR_NO_MATCH);
	}
	h->block_size = bs;
	h->block_count = le64(b + NX_BLOCK_COUNT);
	free(b);

	if ((b = malloc(bs)) == NULL)
		return (FSTYP_ERR_NOMEM);
	if (pread64(h->fd, b, bs, h->offset) != (ssize_t)bs) {
		free(b);
		return (FSTYP_ERR_IO);
	}
	if (!obj_valid(b, bs)) {
		free(b);
		return (FSTYP_ERR_NO_MATCH);
	}
	if ((h->nx = malloc(bs)) == NULL) {
		free(b);
		return (FSTYP_ERR_NOMEM);
	}
	find_newest_nx(h, b);
	free(b);
	return (0);
}

int
fstyp_mod_get_attr(fstyp_mod_handle_t handle, nvlist_t **attrp)
{
	struct fstyp_apfs *h = (struct fstyp_apfs *)handle;
	char buf[64];

	if (h->attr == NULL) {
		if (nvlist_alloc(&h->attr, NV_UNIQUE_NAME_TYPE, 0) != 0)
			return (FSTYP_ERR_NOMEM);
		read_first_volume(h);

		/* apfs-fuse mounts read-only: never dirty for our purpose */
		(void) nvlist_add_boolean_value(h->attr, "gen_clean", B_TRUE);
		if (h->have_volume) {
			uuid_str(h->vol_uuid, buf, sizeof (buf));
			(void) nvlist_add_string(h->attr, "gen_guid", buf);
			if (h->label[0] != '\0') {
				(void) nvlist_add_string(h->attr,
				    "gen_volume_label", h->label);
			}
		} else {
			uuid_str(h->nx + NX_UUID, buf, sizeof (buf));
			(void) nvlist_add_string(h->attr, "gen_guid", buf);
		}
		(void) nvlist_add_uint32(h->attr, "apfs_block_size",
		    h->block_size);
		(void) nvlist_add_uint64(h->attr, "apfs_block_count",
		    h->block_count);
		(void) nvlist_add_uint32(h->attr, "apfs_volumes",
		    h->nvolumes);
		if (h->have_volume) {
			(void) nvlist_add_boolean_value(h->attr,
			    "apfs_encrypted", h->encrypted ? B_TRUE : B_FALSE);
		}
	}
	*attrp = h->attr;
	return (0);
}

int
fstyp_mod_dump(fstyp_mod_handle_t handle, FILE *fout, FILE *ferr)
{
	struct fstyp_apfs *h = (struct fstyp_apfs *)handle;
	char buf[64];

	(void) ferr;
	uuid_str(h->nx + NX_UUID, buf, sizeof (buf));
	(void) fprintf(fout, "container UUID: %s\n", buf);
	(void) fprintf(fout, "block size: %u\n", h->block_size);
	(void) fprintf(fout, "block count: %llu\n",
	    (unsigned long long)h->block_count);
	(void) fprintf(fout, "checkpoint xid: %llu\n",
	    (unsigned long long)h->nx_xid);
	return (0);
}
