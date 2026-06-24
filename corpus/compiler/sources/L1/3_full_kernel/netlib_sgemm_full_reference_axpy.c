// 层级: 3_full_kernel
// 来源: Netlib Reference BLAS (OpenBLAS/reference/sgemmf.f) — 算法转换为 C 行优先
// 干预等级: L1
// 信息注入位置: 源码内（axpy 风格 rank-1 update + 零值跳跃）
// 角色: 完整 SGEMM，参考实现，使用轴更新（axpy）+ B 零值跳过
// 专家对应: Netlib 参考 BLAS sgemm（NN 特化）
// 布局: A[M][K]、B[K][N]、C[M][N] 均为行优先
// 说明: 纯 C，无 intrinsics；算法衍生自 Netlib reference BLAS 的 NN 分支

#include <stddef.h>

void sgemm_full_reference_axpy(
    int M, int N, int K,
    float alpha, float beta,
    float *C, int ldc,
    const float *A, int lda,
    const float *B, int ldb
)
{
    if (beta == 0.0f) {
        for (int i = 0; i < M; ++i) {
            for (int j = 0; j < N; ++j) {
                C[i * ldc + j] = 0.0f;
            }
        }
    } else if (beta != 1.0f) {
        for (int i = 0; i < M; ++i) {
            for (int j = 0; j < N; ++j) {
                C[i * ldc + j] *= beta;
            }
        }
    }

    for (int i = 0; i < M; ++i) {
        for (int l = 0; l < K; ++l) {
            float aik = A[i * lda + l];
            if (aik == 0.0f) continue;

            float temp = alpha * aik;
            const float *brow = B + l * ldb;
            float *crow = C + i * ldc;

            for (int j = 0; j < N; ++j) {
                crow[j] += temp * brow[j];
            }
        }
    }
}
