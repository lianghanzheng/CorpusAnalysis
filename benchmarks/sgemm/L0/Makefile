# L0 full-kernel benchmark
SRC_DIR := ../../../corpus/compiler/sources/L0/3_full_kernel

include ../config.mk

.PHONY: all clean

all: bench_sgemm_l0

bench_sgemm_l0: bench_sgemm.c
	$(CC) $(CFLAGS) \
	    -I$(OPENBLAS_ROOT) \
	    -I$(SRC_DIR) \
	    -I$(SRC_DIR)/../../ \
	    -o $@ bench_sgemm.c \
	    -L$(OPENBLAS_ROOT) -lopenblas

clean:
	rm -f bench_sgemm_l0
