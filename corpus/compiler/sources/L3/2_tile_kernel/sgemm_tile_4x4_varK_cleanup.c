// 层级: 2_tile_kernel
// 角色: 4x4 tile 核，K 可变，含 cleanup
// 专家对应: OpenBLAS sgemm_kernel_4x4 主体
// 布局: A panel 为 Kx4 行优先，B panel 为 Kx4 行优先
// 说明: 纯 C，无 intrinsics
void sgemm_tile_4x4_varK_cleanup(int K, const float *a, const float *b, float *c) {
    float c0 = 0, c1 = 0, c2 = 0, c3 = 0, c4 = 0, c5 = 0, c6 = 0, c7 = 0, c8 = 0, c9 = 0, c10 = 0, c11 = 0, c12 = 0, c13 = 0, c14 = 0, c15 = 0;
    int p = 0;
    for (; p + 3 < K; p += 4) {
        for (int kk = 0; kk < 4; kk++) {
            float a0 = a[(p + kk) * 4 + 0];
            float a1 = a[(p + kk) * 4 + 1];
            float a2 = a[(p + kk) * 4 + 2];
            float a3 = a[(p + kk) * 4 + 3];
            float b0 = b[(p + kk) * 4 + 0];
            float b1 = b[(p + kk) * 4 + 1];
            float b2 = b[(p + kk) * 4 + 2];
            float b3 = b[(p + kk) * 4 + 3];
            c0 += a0 * b0;
            c1 += a0 * b1;
            c2 += a0 * b2;
            c3 += a0 * b3;
            c4 += a1 * b0;
            c5 += a1 * b1;
            c6 += a1 * b2;
            c7 += a1 * b3;
            c8 += a2 * b0;
            c9 += a2 * b1;
            c10 += a2 * b2;
            c11 += a2 * b3;
            c12 += a3 * b0;
            c13 += a3 * b1;
            c14 += a3 * b2;
            c15 += a3 * b3;
        }
    }
    for (; p < K; p++) {
        float a0 = a[p * 4 + 0];
        float a1 = a[p * 4 + 1];
        float a2 = a[p * 4 + 2];
        float a3 = a[p * 4 + 3];
        float b0 = b[p * 4 + 0];
        float b1 = b[p * 4 + 1];
        float b2 = b[p * 4 + 2];
        float b3 = b[p * 4 + 3];
        c0 += a0 * b0;
        c1 += a0 * b1;
        c2 += a0 * b2;
        c3 += a0 * b3;
        c4 += a1 * b0;
        c5 += a1 * b1;
        c6 += a1 * b2;
        c7 += a1 * b3;
        c8 += a2 * b0;
        c9 += a2 * b1;
        c10 += a2 * b2;
        c11 += a2 * b3;
        c12 += a3 * b0;
        c13 += a3 * b1;
        c14 += a3 * b2;
        c15 += a3 * b3;
    }
    c[0] = c0;
    c[1] = c1;
    c[2] = c2;
    c[3] = c3;
    c[4] = c4;
    c[5] = c5;
    c[6] = c6;
    c[7] = c7;
    c[8] = c8;
    c[9] = c9;
    c[10] = c10;
    c[11] = c11;
    c[12] = c12;
    c[13] = c13;
    c[14] = c14;
    c[15] = c15;
}
