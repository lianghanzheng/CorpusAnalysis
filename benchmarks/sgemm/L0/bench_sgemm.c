// Single-core SGEMM benchmark: L0 implementations.
// L0a  sgemm_full_naive_polybench        — VLA row-major, alpha/beta
// L0b  sgemm_full_naive_openblas_fallback — BLAS col-major, alpha/beta
// Assumes row-major C = A * B, alpha=1, beta=0 for the normalized wrapper.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
#include <mach/mach_time.h>

#include "cblas.h"

// ---- L0 implementations ----
#include "polybench_sgemm_full_naive.c"
#include "openblas_sgemm_full_naive_fallback.c"

// ====================================================================
// Timing infrastructure (same as L3 bench_sgemm.c)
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
// ====================================================================

// L0a: VLA-style row-major.  Native:
//   void sgemm_full_naive_polybench(int ni, int nj, int nk,
//       float alpha, float beta, float C[ni][nj], float A[ni][nk], float B[nk][nj]);
static void wrapper_l0a(int M, int N, int K, const float *A, const float *B, float *C) {
    float (*C_vla)[N] = (float (*)[N])C;
    float (*A_vla)[K] = (float (*)[K])A;
    float (*B_vla)[N] = (float (*)[N])B;
    sgemm_full_naive_polybench(M, N, K, 1.0f, 0.0f, C_vla, A_vla, B_vla);
}

// L0b: OpenBLAS col-major.  Native:
//   int sgemm_full_naive_openblas_fallback(BLASLONG M, BLASLONG N, BLASLONG K,
//       IFLOAT *A, BLASLONG lda, FLOAT alpha,
//       IFLOAT *B, BLASLONG ldb, FLOAT beta,
//       FLOAT *C, BLASLONG ldc);
// We transpose row-major -> col-major, call the kernel, then transpose back.
static void wrapper_l0b(int M, int N, int K, const float *A_row, const float *B_row, float *C_row) {
    float *A_col = malloc((size_t)M * K * sizeof(float));
    float *B_col = malloc((size_t)K * N * sizeof(float));
    float *C_col = malloc((size_t)M * N * sizeof(float));

    // A_row[M][K] -> A_col[K][M]:  A_col[i + k*M] = A_row[i*K + k]
    for (int i = 0; i < M; ++i)
        for (int k = 0; k < K; ++k)
            A_col[i + k * M] = A_row[i * K + k];

    // B_row[K][N] -> B_col[N][K]:  B_col[k + j*K] = B_row[k*N + j]
    for (int k = 0; k < K; ++k)
        for (int j = 0; j < N; ++j)
            B_col[k + j * K] = B_row[k * N + j];

    memset(C_col, 0, sizeof(float) * M * N);

    sgemm_full_naive_openblas_fallback(
        M, N, K, A_col, M, 1.0f, B_col, K, 0.0f, C_col, M);

    // C_col[M][N] -> C_row[M][N]:  C_row[i*N + j] = C_col[i + j*M]
    for (int i = 0; i < M; ++i)
        for (int j = 0; j < N; ++j)
            C_row[i * N + j] = C_col[i + j * M];

    free(A_col); free(B_col); free(C_col);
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
        {"l0a_polybench_naive",      wrapper_l0a},
        {"l0b_openblas_fallback",    wrapper_l0b},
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
