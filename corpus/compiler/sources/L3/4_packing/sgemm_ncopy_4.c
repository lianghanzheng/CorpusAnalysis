// 层级: 4_packing
// 角色: 将 A 矩阵的 4 列打包成连续 buffer
// 专家对应: OpenBLAS sgemm_ncopy_4
// 布局: src 为行优先 MxK，dst 为 Mx4 行优先
// 说明: 纯 C，无 intrinsics
void sgemm_ncopy_4(int m, const float *src, int ld, float *dst) {
    for (int i = 0; i < m; i++) {
        for (int j = 0; j < 4; j++) {
            dst[i * 4 + j] = src[i * ld + j];
        }
    }
}
