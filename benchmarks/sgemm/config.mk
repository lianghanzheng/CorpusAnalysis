# Platform configuration for the single-core SGEMM benchmark.
#
# Edit the variables below to match the target ARM platform and the location
# of the BLAS libraries before running `make`.

# ---------------------------------------------------------------------------
# Compilers and target CPU
# ---------------------------------------------------------------------------

CC       := clang
CXX      := clang++

# Target CPU / micro-architecture.  Use the value accepted by -mcpu= on the
# chosen compiler.  Examples:
#   Apple M4              : apple-m4
#   Apple M1/M2/M3        : apple-m1 / apple-m2 / apple-m3
#   AWS Graviton 2/3/4    : neoverse-n1 / neoverse-v1 / neoverse-v2
#   Ampere Altra          : neoverse-n1
#   Generic ARMv8-A       : generic
MCPU     ?= apple-m4

# Extra flags appended to CFLAGS/CXXFLAGS.  Useful for toggling compiler
# options on a per-invocation basis, e.g.:
#   make EXTRA_CFLAGS="-fno-vectorize"
EXTRA_CFLAGS   ?=
EXTRA_CXXFLAGS ?=

# Optimization level and fast-math can be overridden per build (e.g. by
# run_ladder.py).  -ffast-math is intentionally omitted for O0/O2 configs.
OPT        ?= -O3
FAST_MATH  ?= -ffast-math

CFLAGS   := $(OPT) $(FAST_MATH) -mcpu=$(MCPU) -std=c11 -Wall $(EXTRA_CFLAGS)
CXXFLAGS := $(OPT) $(FAST_MATH) -mcpu=$(MCPU) -std=c++14 -Wall $(EXTRA_CXXFLAGS)

# ---------------------------------------------------------------------------
# Dependency paths
# ---------------------------------------------------------------------------

# Paths to the source trees of the three expert BLAS libraries.
OPENBLAS_ROOT := $(HOME)/GitRepo/OpenBLAS
BLIS_ROOT     := $(HOME)/GitRepo/blis
ACL_ROOT      := $(HOME)/GitRepo/ComputeLibrary

# BLIS target architecture as used in its include / lib sub-directories.
# Common values: arm64, armsve, thunderx2, a64fx, etc.
BLIS_ARCH     := arm64

# Build output directory for ARM Compute Library.
# This directory must contain libarm_compute_$(ACL_ISA).dylib / .so.
ACL_BUILD     := $(ACL_ROOT)/build_acl

# ISA suffix of the ACL library to link against (depends on ACL_ARCH_ISA).
# For a NEON-only build:   armv8-a
# For an SVE build:        armv8.2-a-sve
ACL_ISA       := armv8-a

# ---------------------------------------------------------------------------
# Kernel source location (per-level Makefiles override this)
# ---------------------------------------------------------------------------
#
# SRC_DIR is defined in each level's Makefile before including this file.
