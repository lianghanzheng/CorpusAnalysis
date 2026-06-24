// 层级: 3_full_kernel
// 来源: handcrafted following canonical cache-blocked GEMM (no packing)
// 干预等级: L1
// 信息注入位置: 源码内（手写 M/N/K 分块，无 packing）
// 角色: 完整 SGEMM，仅做 cache tiling，不拷贝 A/B panel
// 专家对应: 教科书/课程中常见的分块 GEMM（介于 naive 与 Goto 之间）
// 布局: A[M][K]、B[K][N]、C[M][N] 均为行优先
// 说明: 纯 C，无 intrinsics；块大小可通过编译标志覆盖；无 cleanup 微内核

#include <stddef.h>

#ifndef BLOCK_M
#define BLOCK_M 32
#endif
#ifndef BLOCK_N
#define BLOCK_N 32
#endif
#ifndef BLOCK_K
#define BLOCK_K 32
#endif

void sgemm_full_blocked_no_pack(
    int M, int N, int K,
    float alpha, float beta,
    float *restrict C, int ldc,
    const float *restrict A, int lda,
    const float *restrict B, int ldb
)
{
    // Scale C by beta.
    for (int i = 0; i < M; ++i) {
        for (int j = 0; j < N; ++j) {
            C[i * ldc + j] *= beta;
        }
    }

    for (int ii = 0; ii < M; ii += BLOCK_M) {
        int mc = (ii + BLOCK_M <= M) ? BLOCK_M : (M - ii);

        for (int kk = 0; kk < K; kk += BLOCK_K) {
            int kc = (kk + BLOCK_K <= K) ? BLOCK_K : (K - kk);

            for (int jj = 0; jj < N; jj += BLOCK_N) {
                int nc = (jj + BLOCK_N <= N) ? BLOCK_N : (N - jj);

                // C[ii:ii+mc, jj:jj+nc] += alpha * A[ii:ii+mc, kk:kk+kc]
                //                            * B[kk:kk+kc, jj:jj+nc]
                for (int i = 0; i < mc; ++i) {
                    const float *arow = A + (ii + i) * lda + kk;
                    float *crow = C + (ii + i) * ldc + jj;

                    for (int k = 0; k < kc; ++k) {
                        float a = alpha * arow[k];
                        const float *brow = B + (kk + k) * ldb + jj;

                        for (int j = 0; j < nc; ++j) {
                            crow[j] += a * brow[j];
                        }
                    }
                }
            }
        }
    }
}
