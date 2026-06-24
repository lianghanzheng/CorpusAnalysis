// 层级: 3_full_kernel
// 来源: BLIS ref_kernels/3/bli_gemm_ref.c（结构简化 + 复用现有 L2 组件）
// 干预等级: L2
// 信息注入位置: 构建宏（MR=8, NR=12, KC）+ 源码内 #pragma omp simd
// 角色: 完整 SGEMM，调用 8×12 simd 微核 + packm_cxk
// 专家对应: BLIS 参考 GEMM 驱动
// 布局: A[M][K]、B[K][N]、C[M][N] 均为行优先；packedA 为 Kc×MR 行优先，packedB 为 Kc×NR 行优先
// 说明: 标准 C，含 #pragma omp simd，无 intrinsics；M/N cleanup 由微核内部处理；
//       微核期望 C tile 为列优先（rs_c=1, cs_c=MR），因此用临时 tile 缓冲并拷回。

#include "../blis_minimal.h"
#include <stddef.h>

// Pull in the L2 building blocks so this full kernel can be compiled standalone.
#include "../1_micro_kernel/blis_sgemm_micro_8x12_simd_ref.c"

#define MR 8
#define NR 12

#ifndef KC
#define KC 256
#endif

static void pack_a(
    dim_t m,
    dim_t k,
    const float *restrict A, inc_t lda,
    float *restrict packedA
)
{
    // Pack the m x k row-major submatrix A into packedA[k][MR] row-major,
    // padding with zeros when m < MR.
    for (dim_t i = 0; i < m; ++i) {
        const float *src = A + i * lda;
        float *dst = packedA + i;
        #pragma omp simd
        for (dim_t kk = 0; kk < k; ++kk) {
            dst[kk * MR] = src[kk];
        }
    }
    for (dim_t i = m; i < MR; ++i) {
        float *dst = packedA + i;
        #pragma omp simd
        for (dim_t kk = 0; kk < k; ++kk) {
            dst[kk * MR] = 0.0f;
        }
    }
}

static void pack_b(
    dim_t k,
    dim_t n,
    const float *restrict B, inc_t ldb,
    float *restrict packedB
)
{
    #pragma omp simd
    for (dim_t kk = 0; kk < k; ++kk) {
        const float *src = B + kk * ldb;
        float *dst = packedB + kk * NR;
        for (dim_t j = 0; j < n; ++j) {
            dst[j] = src[j];
        }
        for (dim_t j = n; j < NR; ++j) {
            dst[j] = 0.0f;
        }
    }
}

void bli_sgemm_full_ref(
    dim_t M, dim_t N, dim_t K,
    float alpha, float beta,
    float *restrict C, inc_t ldc,
    const float *restrict A, inc_t lda,
    const float *restrict B, inc_t ldb
)
{
    // Scale C by beta.
    for (dim_t i = 0; i < M; ++i) {
        #pragma omp simd
        for (dim_t j = 0; j < N; ++j) {
            C[i * ldc + j] *= beta;
        }
    }

    float packedA[MR * KC];
    float packedB[NR * KC];
    float C_tile[MR * NR];

    const float beta_zero = 0.0f;

    for (dim_t pc = 0; pc < K; pc += KC) {
        dim_t kc = (pc + KC <= K) ? KC : (K - pc);

        for (dim_t j = 0; j < N; j += NR) {
            dim_t nc = (j + NR <= N) ? NR : (N - j);

            for (dim_t i = 0; i < M; i += MR) {
                dim_t mc = (i + MR <= M) ? MR : (M - i);

                // Pack A[i:i+mc, pc:pc+kc] into packedA[kc][MR] row-major.
                pack_a(mc, kc, A + i * lda + pc, lda, packedA);

                // Pack B[pc:pc+kc, j:j+nc] into packedB[kc][NR] row-major.
                // B is packed once per (pc, j) panel and reused for all i tiles.
                if (i == 0) {
                    pack_b(kc, nc, B + pc * ldb + j, ldb, packedB);
                }

                // Compute alpha*A*B into a column-major tile, then add to C.
                bli_sgemm_8x12_simd_ref(
                    mc, nc, kc,
                    &alpha,
                    packedA, packedB,
                    &beta_zero,
                    C_tile,
                    1, MR,
                    NULL, NULL
                );

                for (dim_t ii = 0; ii < mc; ++ii) {
                    #pragma omp simd
                    for (dim_t jj = 0; jj < nc; ++jj) {
                        C[(i + ii) * ldc + (j + jj)] += C_tile[ii + jj * MR];
                    }
                }
            }
        }
    }
}
