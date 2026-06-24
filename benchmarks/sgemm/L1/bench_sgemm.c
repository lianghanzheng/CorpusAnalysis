// Single-core SGEMM benchmark: L1 implementations.
// L1a  sgemm_full_reference_axpy   — netlib axpy-style, row-major
// L1b  sgemm_full_blocked_no_pack  — cache-blocked, no packing
// L1c  sgemm_full_blocked_goto     — Goto/BLIS-style blocking + packing
// All share: void fn(M,N,K, alpha,beta, C,ldc, A,lda, B,ldb)
// Assumes row-major C = A * B, alpha=1, beta=0.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
#include <mach/mach_time.h>

#include "cblas.h"

// ---- L1 implementations ----
#include "netlib_sgemm_full_reference_axpy.c"
#include "handcrafted_sgemm_full_blocked_no_pack.c"
#include "handcrafted_sgemm_full_blocked_goto.c"

// ====================================================================
// Timing infrastructure
// ====================================================================
static double seconds_per_tick = 0.0;

static double now_seconds(void) {
    static int init = 0;
    if (!init) {
        mach_timebase_info_data_t info;
        mach_timebase_info(&info);
        seconds_per_tick = 1e-9 * (double)info.numer / (double)info.denom;
        init = 1;
    }
    return mach_absolute_time() * seconds_per_tick;
}

static void *aligned_alloc_or_die(size_t bytes) {
    void *p = NULL;
    if (posix_memalign(&p, 64, bytes) != 0) {
        fprintf(stderr, "posix_memalign failed\n");
        exit(1);
    }
    return p;
}

#define ALLOC_FLOAT(n) ((float *)aligned_alloc_or_die(sizeof(float) * (n)))

static void random_matrix(float *p, int rows, int cols) {
    for (int i = 0; i < rows * cols; ++i) {
        p[i] = (float)drand48() * 2.0f - 1.0f;
    }
}

static double max_abs_diff(const float *a, const float *b, int n) {
    double max = 0.0;
    for (int i = 0; i < n; ++i) {
        double d = fabs((double)a[i] - (double)b[i]);
        if (d > max) max = d;
    }
    return max;
}

static void reference_sgemm(int M, int N, int K, const float *A, const float *B, float *C) {
    cblas_sgemm(CblasRowMajor, CblasNoTrans, CblasNoTrans,
                M, N, K, 1.0f, A, K, B, N, 0.0f, C, N);
}

// ====================================================================
// Signature-normalizing wrappers
// All L1 implementations share: void fn(int M, int N, int K,
//     float alpha, float beta, float *C, int ldc,
//     const float *A, int lda, const float *B, int ldb);
// ====================================================================

static void wrapper_l1a(int M, int N, int K, const float *A, const float *B, float *C) {
    sgemm_full_reference_axpy(M, N, K, 1.0f, 0.0f, C, N, A, K, B, N);
}

static void wrapper_l1b(int M, int N, int K, const float *A, const float *B, float *C) {
    sgemm_full_blocked_no_pack(M, N, K, 1.0f, 0.0f, C, N, A, K, B, N);
}

static void wrapper_l1c(int M, int N, int K, const float *A, const float *B, float *C) {
    sgemm_full_blocked_goto(M, N, K, 1.0f, 0.0f, C, N, A, K, B, N);
}

// ====================================================================
// Benchmark + verify
// ====================================================================

struct impl_entry {
    const char *name;
    void (*fn)(int, int, int, const float *, const float *, float *);
};

static double benchmark_impl(const char *name,
                             void (*fn)(int, int, int, const float *, const float *, float *),
                             int M, int N, int K,
                             const float *A, const float *B, float *C,
                             int min_ms, int *out_iters) {
    memset(C, 0, sizeof(float) * M * N);
    fn(M, N, K, A, B, C);

    int iters = 1;
    double elapsed = 0.0;
    while (elapsed * 1000.0 < min_ms) {
        iters *= 2;
        double t0 = now_seconds();
        for (int i = 0; i < iters; ++i) {
            memset(C, 0, sizeof(float) * M * N);
            fn(M, N, K, A, B, C);
        }
        double t1 = now_seconds();
        elapsed = t1 - t0;
    }
    *out_iters = iters;
    return elapsed / iters;
}

static int verify_impl(const char *name,
                       void (*fn)(int, int, int, const float *, const float *, float *),
                       int M, int N, int K,
                       const float *A, const float *B,
                       const float *refC, float *tmpC) {
    memset(tmpC, 0, sizeof(float) * M * N);
    fn(M, N, K, A, B, tmpC);
    double err = max_abs_diff(tmpC, refC, M * N);
    if (err > 1e-3) {
        fprintf(stderr, "VERIFY FAIL: %s M=%d N=%d K=%d max_err=%.6e\n", name, M, N, K, err);
        return 1;
    }
    return 0;
}

int main(void) {
    srand48(42);

    int sizes[] = {64, 96, 128, 192, 256, 384, 512, 768, 1024};
    int n_sizes = sizeof(sizes) / sizeof(sizes[0]);

    struct impl_entry impls[] = {
        {"l1a_netlib_axpy",        wrapper_l1a},
        {"l1b_blocked_no_pack",    wrapper_l1b},
        {"l1c_blocked_goto",       wrapper_l1c},
    };
    int n_impls = sizeof(impls) / sizeof(impls[0]);

    printf("implementation,M,N,K,iters,sec,gflops,status\n");

    for (int s = 0; s < n_sizes; ++s) {
        int M = sizes[s], N = sizes[s], K = sizes[s];
        float *A = ALLOC_FLOAT(M * K);
        float *B = ALLOC_FLOAT(K * N);
        float *C = ALLOC_FLOAT(M * N);
        float *refC = ALLOC_FLOAT(M * N);
        random_matrix(A, M, K);
        random_matrix(B, K, N);

        memset(refC, 0, sizeof(float) * M * N);
        reference_sgemm(M, N, K, A, B, refC);

        for (int i = 0; i < n_impls; ++i) {
            if (verify_impl(impls[i].name, impls[i].fn, M, N, K, A, B, refC, C)) {
                fprintf(stderr, "VERIFY FAIL: %s M=%d N=%d K=%d\n",
                        impls[i].name, M, N, K);
                continue;
            }

            int iters = 0;
            double sec = benchmark_impl(impls[i].name, impls[i].fn,
                                        M, N, K, A, B, C, 200, &iters);
            double gflops = 2.0 * M * N * K / sec / 1e9;
            printf("%s,%d,%d,%d,%d,%.6f,%.2f,ok\n",
                   impls[i].name, M, N, K, iters, sec, gflops);
            fflush(stdout);
        }

        free(A); free(B); free(C); free(refC);
    }

    return 0;
}
