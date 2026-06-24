# Single-core SGEMM benchmark Makefile
#
# Platform-specific settings (compiler, library paths, target CPU, etc.) are
# read from config.mk.  Copy config.mk.example to config.mk and edit it before
# building on a new machine / platform.

SRC_DIR := ../../../corpus/compiler/sources/L3/3_full_kernel

include ../config.mk

OUR_SRCS := $(SRC_DIR)/sgemm_full_naive.c \
            $(SRC_DIR)/sgemm_full_tiled.c \
            $(SRC_DIR)/sgemm_full_blocked_8x8.c \
            $(SRC_DIR)/sgemm_full_blocked_8x8_restrict.c \
            $(SRC_DIR)/sgemm_full_blocked_8x8_prefetch.c \
            $(SRC_DIR)/sgemm_full_blocked_6x16.c

OUR_OBJS := $(patsubst $(SRC_DIR)/%.c, %.o, $(OUR_SRCS))

.PHONY: all clean run-openblas run-blis run-acl

all: bench_sgemm_openblas bench_sgemm_blis bench_sgemm_acl

bench_sgemm_openblas: bench_sgemm.c $(OUR_OBJS)
	$(CC) $(CFLAGS) -I$(OPENBLAS_ROOT) -I$(SRC_DIR) \
	    -o $@ bench_sgemm.c $(OUR_OBJS) \
	    -L$(OPENBLAS_ROOT) -lopenblas

bench_sgemm_blis: bench_sgemm.c $(OUR_OBJS)
	$(CC) $(CFLAGS) -DUSE_BLIS -I$(BLIS_ROOT)/include/$(BLIS_ARCH) -I$(SRC_DIR) \
	    -o $@ bench_sgemm.c $(OUR_OBJS) \
	    $(BLIS_ROOT)/lib/$(BLIS_ARCH)/libblis.a

bench_sgemm_acl: bench_sgemm_acl.o $(OUR_OBJS) acl_wrapper.o
	$(CXX) $(CXXFLAGS) -o $@ bench_sgemm_acl.o $(OUR_OBJS) acl_wrapper.o \
	    $(ACL_BUILD)/libarm_compute_$(ACL_ISA).dylib

bench_sgemm_acl.o: bench_sgemm.c
	$(CC) $(CFLAGS) -DUSE_ACL -I$(ACL_ROOT) -I$(ACL_ROOT)/include -I$(SRC_DIR) -c -o $@ $<

acl_wrapper.o: acl_wrapper.cpp
	$(CXX) $(CXXFLAGS) -I$(ACL_ROOT) -I$(ACL_ROOT)/include -c -o $@ $<

%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -c -o $@ $<

run-openblas: bench_sgemm_openblas
	OPENBLAS_NUM_THREADS=1 ./bench_sgemm_openblas

run-blis: bench_sgemm_blis
	./bench_sgemm_blis

run-acl: bench_sgemm_acl
	DYLD_LIBRARY_PATH=$(ACL_BUILD) ./bench_sgemm_acl

clean:
	rm -f bench_sgemm bench_sgemm_openblas bench_sgemm_blis bench_sgemm_acl \
	    bench_sgemm_acl.o $(OUR_OBJS) acl_wrapper.o
