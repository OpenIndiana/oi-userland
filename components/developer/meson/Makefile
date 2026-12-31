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
#   $WS_TOOLS/python-integrate-project -d developer/meson meson
#

BUILD_STYLE = pyproject
USE_COMMON_TEST_MASTER = no

include ../../../make-rules/shared-macros.mk

COMPONENT_NAME =		meson
HUMAN_VERSION =			1.11.2
COMPONENT_SUMMARY =		A high performance build system
COMPONENT_PROJECT_URL =		https://mesonbuild.com
COMPONENT_ARCHIVE_URL =		\
	https://github.com/mesonbuild/meson/releases/download/$(HUMAN_VERSION)/$(COMPONENT_ARCHIVE)
COMPONENT_ARCHIVE_HASH =	\
	sha256:698feae069cef3ecd4d7aaf281d7df359bdfcf555a9a1564383d3b913fa8a736
COMPONENT_LICENSE =		Apache-2.0
COMPONENT_LICENSE_FILE =	COPYING

# Manifest options for developer/build/meson package
COMPONENT_FMRI.meson-meta =		developer/build/meson
COMPONENT_CLASSIFICATION.meson-meta =	Development/Distribution Tools

TEST_STYLE = custom

include $(WS_MAKE_RULES)/common.mk

# Every python variant installs the same polkit policy from the built wheel
# into the shared proto area, so drop it to avoid a FileExistsError when the
# next variant is installed.
COMPONENT_POST_INSTALL_ACTION += $(RM) -r $(PROTOUSRSHAREDIR)/polkit-1 ;

# Rename section 1 man page(s) to contain version number
COMPONENT_POST_INSTALL_ACTION += \
	for f in $(PROTOUSRSHAREMAN1DIR)/*.1 ; do \
		[[ -f $$f ]] || continue ; \
		for v in $(PYTHON_VERSIONS) ; do \
			[[ "$$f" == "$${f%%$$v.1}" ]] || continue 2 ; \
		done ; \
		$(MV) $$f $${f%%.1}-$(PYTHON_VERSION).1 ; \
	done ;

# Replace Python version in man page file paths
GENERATE_EXTRA_SED += -e 's|\(usr/share/man/man.*-\)3\.[0-9]\{1,\}\(\.[0-9]\)|\1$$(PYVER)\2|'

# Custom test style
# See also: https://mesonbuild.com/MesonCI.html
COMPONENT_TEST_CMD = $(PYTHON) run_tests.py
COMPONENT_TEST_ARGS =
COMPONENT_TEST_ARGS += -v		# verbose
COMPONENT_TEST_ARGS += --failfast
COMPONENT_TEST_TARGETS =
COMPONENT_TEST_ENV += PYTEST_ADDOPTS="$(PYTEST_ADDOPTS)"
# Testing expects GNU msgfmt and GNU make
COMPONENT_TEST_ENV += PATH="$(PATH.gnu)"
# Testing needs to find Qt5/Qt6 libraries; the ObjC++ sanity-check
# executables are linked with clang++ against the gcc runtime library,
# which is not in the default library search path.
COMPONENT_TEST_ENV += LD_LIBRARY_PATH=$(QT5_LIBDIR):$(QT6_LIBDIR):$(GCC_LIBDIR)
# CMake tests need the CMake package directory.
COMPONENT_TEST_ENV += CMAKE_PREFIX_PATH=/usr/lib/$(MACH64)/cmake
# Testing needs additional files from the proto area.
COMPONENT_TEST_ENV += PYTHONPATH=$(PROTOPYTHONVENDORDIR):$(COMPONENT_TEST_DIR)
# test_meson_installed runs 'pip install --prefix'; pip must ignore the
# pkg-installed meson, whose RECORD file pkg(5) does not write, otherwise
# the uninstall attempt fails the test.
COMPONENT_TEST_ENV += PIP_IGNORE_INSTALLED=1
# The build environment exports the ccache wrappers as CC/CXX; meson's
# test framework does not recognise them (test_compiler_detection,
# test_c_link_args_and_env, test_env_cflags_ldflags).  Use the real
# compilers - COMPONENT_TEST_ENV is applied last, so these win.
COMPONENT_TEST_ENV += CC=$(or $(CC_gcc_64),$(CC.gcc.64))
COMPONENT_TEST_ENV += CXX=$(or $(CXX_gcc_64),$(CXX.gcc.64))

# Exhausts memory
PYTEST_ADDOPTS += --deselect unittests/linuxliketests.py::LinuxlikeTests::test_generate_gir_with_address_sanitizer
# Uses valgrind and fails (needs further investigation)
PYTEST_ADDOPTS += --deselect unittests/allplatformstests.py::AllPlatformTests::test_testsetups
# Python 2 test that fails in our environment
PYTEST_ADDOPTS += --deselect unittests/machinefiletests.py::NativeFileTests::test_python_module
# Use -fsanitize=address, which is not supported on illumos; upstream
# skips these on Cygwin/OpenBSD only
PYTEST_ADDOPTS += --deselect unittests/linuxliketests.py::LinuxlikeTests::test_c_link_args_and_env
PYTEST_ADDOPTS += --deselect unittests/linuxliketests.py::LinuxlikeTests::test_env_cflags_ldflags
# Builds the gnome test tree with the gir subdirectory; g-ir-scanner needs
# GObject-2.0.gir, which no package in oi-userland delivers (glib 2.90 and
# newer stopped shipping the GIR files), so the ninja stage cannot succeed.
PYTEST_ADDOPTS += --deselect unittests/linuxliketests.py::LinuxlikeTests::test_old_gnome_module_codepaths

# Remove timing
COMPONENT_TEST_TRANSFORMS += "-e '/^Total .*time:/d'"
# Random directory name
COMPONENT_TEST_TRANSFORMS += "-e 's|/tmp/.*/garbage[^/]*|\$$(TMPDIR)|'"
# Varies between test runs
COMPONENT_TEST_TRANSFORMS += "-e 's/Generating targets:.*//g'"
# Temporary build directory names and build timestamps vary between runs
COMPONENT_TEST_TRANSFORMS += "-e 's|/tmp/tmp[a-zA-Z0-9_]*|\$$(TMPDIR)|g'"
COMPONENT_TEST_TRANSFORMS += "-e 's|^Build started at .*|Build started at <timestamp>|'"
# pytest-xdist numbers the workers, the number of a given test is not stable
COMPONENT_TEST_TRANSFORMS += "-e 's|^\[gw[0-9]+\]|[gwN]|'"
# gpep517/setuptools emits unordered per-file build logs; they are not
# test results and must not make the master unstable.
COMPONENT_TEST_TRANSFORMS += "-e '/root INFO/d'"
COMPONENT_TEST_TRANSFORMS += "-e '/wheel INFO/d'"
COMPONENT_TEST_TRANSFORMS += "-e '/gpep517 INFO/d'"
# pip rebuilds the wheel for every run, its hash is not stable
COMPONENT_TEST_TRANSFORMS += "-e 's|sha256=[0-9a-f]\{64\}|sha256=<varies>|g'"
# gpep517 / setuptools log lines carry the wall clock timestamp of the run;
# it is not always at the beginning of the line (pytest prefixes the first
# line of the captured output with the test name).
COMPONENT_TEST_TRANSFORMS += "-e 's|[0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\} [0-9]\{2\}:[0-9]\{2\}:[0-9]\{2\},[0-9]\{3\} |<timestamp> |g'"
# pip builds the wheel in a randomly named temporary directory
COMPONENT_TEST_TRANSFORMS += "-e 's|/\.tmp-[a-z0-9]\{1,\}/|/<tmpname>/|g'"
# The pytest warnings summary and the warning count in the summary line
# vary between runs (test order and parallel workers); Python 3.14 emits
# EncodingWarnings while 3.9 does not.  Drop them so the master is stable.
COMPONENT_TEST_TRANSFORMS += "-e '/^=\{1,\} warnings summary/,/^-- Docs: https/d'"
COMPONENT_TEST_TRANSFORMS += "-e 's/, [0-9]\{1,\} warnings//g'"

# This project does not support tox so we need to provide test requirements
# manually.
TEST_REQUIRED_PACKAGES.python += library/python/pytest-xdist
TEST_REQUIRED_PACKAGES.python += library/python/gpep517

# Manually added test dependencies to make sure we test as much as possible and
# to get consistent test results
TEST_REQUIRED_PACKAGES += developer/documentation-tool/doxygen
TEST_REQUIRED_PACKAGES += developer/documentation-tool/gtk-doc
TEST_REQUIRED_PACKAGES += library/c++/hdf5
TEST_REQUIRED_PACKAGES += library/qt5
TEST_REQUIRED_PACKAGES += library/qt6

# Auto-generated dependencies
REQUIRED_PACKAGES.python += library/python/setuptools
REQUIRED_PACKAGES.python += runtime/python
