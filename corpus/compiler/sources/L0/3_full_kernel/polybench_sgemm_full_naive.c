// 层级: 3_full_kernel
// 来源: PolyBenchC-4.2.1 linear-algebra/blas/gemm/gemm.c
// 干预等级: L0
// 信息注入位置: 无（零干预）
// 角色: 完整 SGEMM，朴素三重循环
// 专家对应: 教材/基准测试中的 baseline GEMM
// 布局: A[M][K] 行优先，B[K][N] 行优先，C[M][N] 行优先
// 说明: 标准 C，无 intrinsics，无 restrict，无 tiling

void sgemm_full_naive_polybench(
    int ni,
    int nj,
    int nk,
    float alpha,
    float beta,
    float C[ni][nj],
    float A[ni][nk],
    float B[nk][nj]
)
{
    int i, j, k;

    for (i = 0; i < ni; i++) {
        for (j = 0; j < nj; j++)
            C[i][j] *= beta;
        for (k = 0; k < nk; k++) {
            for (j = 0; j < nj; j++)
                C[i][j] += alpha * A[i][k] * B[k][j];
        }
    }
}
