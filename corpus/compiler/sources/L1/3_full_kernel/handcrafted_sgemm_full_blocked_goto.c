// 层级: 3_full_kernel
// 来源: handcrafted following Goto/BLIS blocking algorithm
// 干预等级: L1
// 信息注入位置: 源码内（显式 M/N/K 分块与 A/B panel packing）
// 角色: 完整 SGEMM，Goto 风格分块 + packing，无微内核函数拆分
// 专家对应: BLIS/OpenBLAS Goto-style full GEMM driver
// 布局: A[M][K]、B[K][N]、C[M][N] 均为行优先；packedA 为 Kc x Mc 行优先，packedB 为 Kc x Nc 行优先
// 说明: 纯 C，无 intrinsics；使用 restrict 暴露无别名信息；块大小可通过编译标志覆盖

#include <stddef.h>

#ifndef MC
#define MC 64
#endif
#ifndef NC
#define NC 64
#endif
#ifndef KC
#define KC 128
#endif

static inline void pack_a(
    int mc, int kc,
    const float *restrict A, int lda,
    float *restrict packedA
) {
    for (int k = 0; k < kc; k++) {
        for (int i = 0; i < mc; i++) {
            packedA[k * mc + i] = A[i * lda + k];
        }
    }
}

static inline void pack_b(
    int kc, int nc,
    const float *restrict B, int ldb,
    float *restrict packedB
) {
    for (int k = 0; k < kc; k++) {
        for (int j = 0; j < nc; j++) {
            packedB[k * nc + j] = B[k * ldb + j];
        }
    }
}

void sgemm_full_blocked_goto(
    int M, int N, int K,
    float alpha, float beta,
    float *restrict C, int ldc,
    const float *restrict A, int lda,
    const float *restrict B, int ldb
) {
    float packedA[MC * KC];
    float packedB[KC * NC];

    for (int i = 0; i < M; i++) {
        for (int j = 0; j < N; j++) {
            C[i * ldc + j] *= beta;
        }
    }

    for (int jc = 0; jc < N; jc += NC) {
        int nc = (jc + NC <= N) ? NC : (N - jc);
        for (int pc = 0; pc < K; pc += KC) {
            int kc = (pc + KC <= K) ? KC : (K - pc);
            pack_b(kc, nc, &B[pc * ldb + jc], ldb, packedB);

            for (int ic = 0; ic < M; ic += MC) {
                int mc = (ic + MC <= M) ? MC : (M - ic);
                pack_a(mc, kc, &A[ic * lda + pc], lda, packedA);

                for (int k = 0; k < kc; k++) {
                    const float *restrict brow = &packedB[k * nc];
                    const float *restrict arow = &packedA[k * mc];
                    for (int i = 0; i < mc; i++) {
                        float a = arow[i];
                        float *restrict crow = &C[(ic + i) * ldc + jc];
                        for (int j = 0; j < nc; j++) {
                            crow[j] += alpha * a * brow[j];
                        }
                    }
                }
            }
        }
    }
}
