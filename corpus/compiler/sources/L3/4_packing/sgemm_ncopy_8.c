// 层级: 4_packing
// 角色: 将 A 矩阵的 8 列打包成连续 buffer
// 专家对应: OpenBLAS sgemm_ncopy_8
// 布局: src 为行优先 MxK，dst 为 Mx8 行优先
// 说明: 纯 C，无 intrinsics
void sgemm_ncopy_8(int m, const float *src, int ld, float *dst) {
    for (int i = 0; i < m; i++) {
        for (int j = 0; j < 8; j++) {
            dst[i * 8 + j] = src[i * ld + j];
        }
    }
}
