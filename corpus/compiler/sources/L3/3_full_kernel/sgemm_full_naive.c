// 层级: 3_full_kernel
// 角色: 完整 sGEMM，朴素三层循环
// 专家对应: 通用 BLAS 回退路径
// 布局: A[M][K], B[K][N], C[M][N] 行优先
// 说明: 纯 C，无 intrinsics
void sgemm_full_naive(int M, int N, int K,
                      const float *a, const float *b, float *c) {
    for (int i = 0; i < M; i++) {
        for (int j = 0; j < N; j++) {
            float sum = 0.0f;
            for (int p = 0; p < K; p++) {
                sum += a[i * K + p] * b[p * N + j];
            }
            c[i * N + j] = sum;
        }
    }
}
