// 层级: 4_packing
// 角色: 将 B 矩阵的 8 行转置打包成连续 buffer
// 专家对应: OpenBLAS sgemm_tcopy_8
// 布局: src 为行优先 KxN，dst 为 8xK 行优先（转置后）
// 说明: 纯 C，无 intrinsics
void sgemm_tcopy_8(int k, const float *src, int ld, float *dst) {
    for (int j = 0; j < 8; j++) {
        for (int i = 0; i < k; i++) {
            dst[j * k + i] = src[i * ld + j];
        }
    }
}
