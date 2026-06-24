// Single-core SGEMM benchmark: L2 implementation.
// L2   bli_sgemm_full_ref  — BLIS reference 8×12 driver, packing + micro-kernel
// Native: void bli_sgemm_full_ref(dim_t M, dim_t N, dim_t K,
//     float alpha, float beta, float *C, inc_t ldc,
//     const float *A, inc_t lda, const float *B, inc_t ldb);
// Assumes row-major C = A * B, alpha=1, beta=0.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
#include <mach/mach_time.h>

#include "cblas.h"

// ---- L2 implementation (includes its own micro-kernel via relative path) ----
#include "blis_sgemm_full_ref.c"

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
// Signature-normalizing wrapper
// dim_t = long, inc_t = long — pass parameters as (dim_t) casts.
// ====================================================================

static void wrapper_l2(int M, int N, int K, const float *A, const float *B, float *C) {
    bli_sgemm_full_ref((long)M, (long)N, (long)K, 1.0f, 0.0f,
                       C, (long)N, A, (long)K, B, (long)N);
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
        {"l2_blis_8x12_driver", wrapper_l2},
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
