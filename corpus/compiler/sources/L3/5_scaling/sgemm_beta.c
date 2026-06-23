// 层级: 5_scaling
// 角色: C 矩阵乘以 beta
// 专家对应: OpenBLAS sgemm_beta
// 布局: C[M][N] 行优先
// 说明: 纯 C，无 intrinsics
void sgemm_beta(int M, int N, float beta, float *c, int ldc) {
    for (int i = 0; i < M; i++) {
        for (int j = 0; j < N; j++) {
            c[i * ldc + j] *= beta;
        }
    }
}
