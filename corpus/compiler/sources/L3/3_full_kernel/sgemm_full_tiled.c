// 层级: 3_full_kernel
// 角色: 完整 sGEMM，32x32 tiling，无显式微内核调用
// 专家对应: 带缓存分块的通用实现
// 布局: A[M][K], B[K][N], C[M][N] 行优先
// 说明: 纯 C，无 intrinsics
#define TILE 32

void sgemm_full_tiled(int M, int N, int K,
                      const float *a, const float *b, float *c) {
    for (int i0 = 0; i0 < M; i0 += TILE) {
        for (int j0 = 0; j0 < N; j0 += TILE) {
            for (int p0 = 0; p0 < K; p0 += TILE) {
                for (int i = i0; i < i0 + TILE && i < M; i++) {
                    for (int j = j0; j < j0 + TILE && j < N; j++) {
                        float sum = c[i * N + j];
                        for (int p = p0; p < p0 + TILE && p < K; p++) {
                            sum += a[i * K + p] * b[p * N + j];
                        }
                        c[i * N + j] = sum;
                    }
                }
            }
        }
    }
}
