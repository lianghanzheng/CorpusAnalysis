// Single-core SGEMM benchmark: our implementations vs OpenBLAS/BLIS/ACL.
// Assumes row-major C = A * B, alpha=1, beta=0.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
#include <mach/mach_time.h>  // macOS high-res timer

// Library under test:
//   USE_BLIS -> BLIS cblas_sgemm
//   USE_ACL  -> ARM Compute Library NEGEMM
//   default  -> OpenBLAS cblas_sgemm
#ifdef USE_BLIS
#include "blis.h"
#elif defined(USE_ACL)
#include "acl_wrapper.h"
#else
#include "cblas.h"
#endif

// Our full-kernel implementations
void sgemm_full_naive(int M, int N, int K, const float *a, const float *b, float *c);
void sgemm_full_tiled(int M, int N, int K, const float *a, const float *b, float *c);
void sgemm_full_blocked_8x8(int M, int N, int K, const float *a, const float *b, float *c);
void sgemm_full_blocked_8x8_restrict(int M, int N, int K, const float *a, const float *b, float *c);
void sgemm_full_blocked_8x8_prefetch(int M, int N, int K, const float *a, const float *b, float *c);
void sgemm_full_blocked_6x16(int M, int N, int K, const float *a, const float *b, float *c);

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

static double benchmark_impl(const char *name,
                             void (*fn)(int, int, int, const float *, const float *, float *),
                             int M, int N, int K,
                             const float *A, const float *B, float *C,
                             int min_ms, int *out_iters) {
    // Warmup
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

static void library_sgemm_wrapper(int M, int N, int K, const float *A, const float *B, float *C) {
#if defined(USE_ACL)
    acl_sgemm_wrapper(M, N, K, A, B, C);
#else
    cblas_sgemm(CblasRowMajor, CblasNoTrans, CblasNoTrans,
                M, N, K, 1.0f, A, K, B, N, 0.0f, C, N);
#endif
}

static double max_abs_diff(const float *a, const float *b, int n) {
    double max = 0.0;
    for (int i = 0; i < n; ++i) {
        double d = fabs((double)a[i] - (double)b[i]);
        if (d > max) max = d;
    }
    return max;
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

struct impl_entry {
    const char *name;
    void (*fn)(int, int, int, const float *, const float *, float *);
    int requires_tile_multiple;  // if true, only run on multiples of tile size
    int tile_m;
    int tile_n;
};

int main(int argc, char **argv) {
    srand48(42);

    // Include sizes divisible by both 8 and 16, and also 48 (lcm of 6 and 16)
    // so that our_blocked_6x16 can run.
    int sizes[] = {64, 96, 128, 192, 256, 384, 512, 768, 1024};
    int n_sizes = sizeof(sizes) / sizeof(sizes[0]);

    struct impl_entry impls[] = {
        {"library_blas", library_sgemm_wrapper, 0, 0, 0},
        {"our_naive", sgemm_full_naive, 0, 0, 0},
        {"our_tiled", sgemm_full_tiled, 0, 0, 0},
        {"our_blocked_8x8", sgemm_full_blocked_8x8, 1, 8, 8},
        {"our_blocked_8x8_restrict", sgemm_full_blocked_8x8_restrict, 1, 8, 8},
        {"our_blocked_8x8_prefetch", sgemm_full_blocked_8x8_prefetch, 1, 8, 8},
        {"our_blocked_6x16", sgemm_full_blocked_6x16, 1, 6, 16},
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

        // Reference result from the linked BLAS library.
        memset(refC, 0, sizeof(float) * M * N);
        library_sgemm_wrapper(M, N, K, A, B, refC);

        for (int i = 0; i < n_impls; ++i) {
            if (impls[i].requires_tile_multiple &&
                (M % impls[i].tile_m != 0 || N % impls[i].tile_n != 0)) {
                continue;
            }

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

        free(A);
        free(B);
        free(C);
        free(refC);
    }

    return 0;
}
