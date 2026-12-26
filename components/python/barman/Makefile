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
#   $WS_TOOLS/python-integrate-project barman
#

BUILD_STYLE = pyproject

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		barman
HUMAN_VERSION =			3.21.0
COMPONENT_SUMMARY =		Backup and Recovery Manager for PostgreSQL
COMPONENT_PROJECT_URL =		https://www.pgbarman.org/
COMPONENT_ARCHIVE_URL =		\
	https://github.com/EnterpriseDB/barman/archive/refs/tags/release/$(HUMAN_VERSION).tar.gz
COMPONENT_ARCHIVE_HASH =	\
	sha256:70c219472af426954f1f2a717a4314f1d7d62a417882e0344aa62520a52d7374
COMPONENT_LICENSE =		GPL-3.0-only
COMPONENT_LICENSE_FILE =	LICENSE

TEST_STYLE = pytest

COMPONENT_FMRI =		database/postgres/barman
COMPONENT_CLASSIFICATION =	System/Databases

# Github tarball use different source directory than sdist
COMPONENT_SRC =			barman-release-$(HUMAN_VERSION)

# This is a standalone application.  Since no other Python project depends on
# it we just provide single unversioned package.
SINGLE_PYTHON_VERSION = yes

# barman 3.20.0 and newer require Python >= 3.12 (upstream); the default
# Python 3.9 does not meet that, so build the single package for 3.14.
PYTHON_VERSION =		3.14

# release-monitoring.org project id for barman
COMPONENT_ANITYA_ID=		164

include $(WS_MAKE_RULES)/common.mk

# Make sure man pages are installed at proper location
PYTHON_DATA=$(USRDIR)

# Install example configuration files
COMPONENT_POST_INSTALL_ACTION += \
	DOC_DIR=$(PROTO_DIR)/usr/share/barman ; \
	$(MKDIR) $$DOC_DIR ; \
	$(CP) $(SOURCE_DIR)/doc/barman.conf $$DOC_DIR/barman.conf-example ; \
	for file in $(SOURCE_DIR)/doc/barman.d/*.conf-template ; do \
		$(CP) $$file $$DOC_DIR/$$(basename $$file | $(GSED) -e 's:template:example:g') ; \
	done ;

# Install additional /etc files
COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -d $(PROTOETCSECDIR)/exec_attr.d ; \
	$(INSTALL) $(COMPONENT_DIR)/files/exec_attr $(PROTOETCSECDIR)/exec_attr.d/barman ; \
	$(INSTALL) -d $(PROTOETCSECDIR)/prof_attr.d ; \
	$(INSTALL) $(COMPONENT_DIR)/files/prof_attr $(PROTOETCSECDIR)/prof_attr.d/barman ; \
	$(INSTALL) -d $(PROTOETCDIR)/user_attr.d/prof_attr.d ; \
	$(INSTALL) $(COMPONENT_DIR)/files/user_attr $(PROTOETCDIR)/user_attr.d/barman ; \
	$(INSTALL) $(COMPONENT_DIR)/files/barman.conf $(PROTOETCDIR)/barman.conf ;

# Install additional man page
COMPONENT_POST_INSTALL_ACTION += \
	$(INSTALL) -d $(PROTOUSRSHAREMAN4DIR) ; \
	$(INSTALL) $(COMPONENT_DIR)/files/barman.conf.4 $(PROTOUSRSHAREMAN4DIR) ;

# We have no packages needed for cloud testing so we need to skip following tests
PYTEST_ADDOPTS += --ignore tests/test_barman_cloud_backup_delete.py
# 3.21.0 imports barman.clients.cloud_backup_delete here, which imports
# barman.cloud_providers.aws_s3 (and thus botocore) at module level.
PYTEST_ADDOPTS += --ignore tests/test_barman_cloud_backup_list.py
PYTEST_ADDOPTS += --ignore tests/test_barman_cloud_backup_show.py
PYTEST_ADDOPTS += --ignore tests/test_barman_cloud_wal_archive.py
PYTEST_ADDOPTS += --ignore tests/test_cloud.py
PYTEST_ADDOPTS += --ignore tests/test_cloud_snapshot_interface.py
PYTEST_ADDOPTS += --ignore tests/test_infofile.py
PYTEST_ADDOPTS += --ignore tests/test_output.py
PYTEST_ADDOPTS += --deselect tests/test_backup.py::TestBackup::test_delete_cloud_backup_data_check_object_lock[True]
PYTEST_ADDOPTS += --deselect tests/test_backup.py::TestBackup::test_delete_cloud_backup_data_check_object_lock_non_s3_warning

# We have no python-snappy packaged yet
PYTEST_ADDOPTS += --deselect tests/test_cloud_compression.py::TestGetCompressor::test_returns_snappy_compressor_for_snappy
PYTEST_ADDOPTS += --deselect tests/test_cloud_compression.py::TestSnappyCompressor::test_inherits_from_chunked_compressor
PYTEST_ADDOPTS += --deselect tests/test_cloud_compression.py::TestSnappyCompressor::test_compress_and_decompress_single_chunk
PYTEST_ADDOPTS += --deselect tests/test_cloud_compression.py::TestSnappyCompressor::test_flush_returns_empty_bytes
PYTEST_ADDOPTS += --deselect tests/test_cloud_compression.py::TestChunkedCompressorInterface::test_compressor_has_required_methods[snappy]
PYTEST_ADDOPTS += --deselect tests/test_cloud_compression.py::TestChunkedCompressorInterface::test_compressor_roundtrip[snappy]

# 3.21.0 adds AWS SSE customer key tests that patch
# barman.cloud_providers.aws_s3 (which imports botocore) at runtime.
PYTEST_ADDOPTS += --deselect tests/test_barman_cloud_backup.py::TestCloudBackup::test_aws_sse_customer_key_arg
PYTEST_ADDOPTS += --deselect tests/test_barman_cloud_restore.py::TestCloudRestoreAwsEncryptionArgs::test_sse_customer_key_not_set
PYTEST_ADDOPTS += --deselect tests/test_barman_cloud_restore.py::TestCloudRestoreAwsEncryptionArgs::test_sse_customer_key_passed_to_cloud_interface
PYTEST_ADDOPTS += --deselect tests/test_barman_cloud_wal_restore.py::TestCloudWalRestoreAwsEncryptionArgs::test_sse_customer_key_not_set
PYTEST_ADDOPTS += --deselect tests/test_barman_cloud_wal_restore.py::TestCloudWalRestoreAwsEncryptionArgs::test_sse_customer_key_passed_to_cloud_interface

# We have no cramjam packaged yet
PYTEST_ADDOPTS += --ignore tests/test_compressor.py

# https://github.com/EnterpriseDB/barman/issues/869
PYTEST_ADDOPTS += --deselect tests/test_annotations.py::TestAnnotationManagerFile::test_delete_one_of_many_annotations
PYTEST_ADDOPTS += --deselect tests/test_backup.py::TestWalCleanup::test_delete_wal_cleanup_if_oldest_two_nokeep_and_standalone

# Python 3.14 argparse derives the program name for "python -m" invocations
# as "python3.14 -m pytest" instead of the basename(sys.argv[0]) this test
# expects; the test harness runs pytest via "python -m pytest".
PYTEST_ADDOPTS += --deselect tests/test_cli.py::TestCliHelp::test_help_output

# Random directory name
COMPONENT_TEST_TRANSFORMS += "-e 's|/tmp/.*/garbage[^/]*|\$$(TMPDIR)|'"

# The test dependencies are declared in the PEP 735 "test" dependency group
# (pytest, mock, pytest-cov).
TEST_REQUIREMENTS_PEP735 += test

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/psycopg2
REQUIRED_PACKAGES.python += library/python/python-dateutil
REQUIRED_PACKAGES.python += library/python/uv-build
REQUIRED_PACKAGES.python += runtime/python
TEST_REQUIRED_PACKAGES.python += library/python/mock
TEST_REQUIRED_PACKAGES.python += library/python/pytest
TEST_REQUIRED_PACKAGES.python += library/python/pytest-cov
