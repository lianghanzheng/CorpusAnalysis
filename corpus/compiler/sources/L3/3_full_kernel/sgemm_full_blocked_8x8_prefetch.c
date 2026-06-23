// 层级: 3_full_kernel
// 角色: 完整 sGEMM，外层循环调用 8x8 微内核
// 专家对应: OpenBLAS/KleidiAI blocked kernel
// 布局: A[M][K], B[K][N], C[M][N] 行优先
// 说明: 纯 C，无 intrinsics
static void sgemm_micro_8x8_varK(int K, const float *a, int lda, const float *b, int ldb, float *c, int ldc) {
    float c0 = 0, c1 = 0, c2 = 0, c3 = 0, c4 = 0, c5 = 0, c6 = 0, c7 = 0, c8 = 0, c9 = 0, c10 = 0, c11 = 0, c12 = 0, c13 = 0, c14 = 0, c15 = 0, c16 = 0, c17 = 0, c18 = 0, c19 = 0, c20 = 0, c21 = 0, c22 = 0, c23 = 0, c24 = 0, c25 = 0, c26 = 0, c27 = 0, c28 = 0, c29 = 0, c30 = 0, c31 = 0, c32 = 0, c33 = 0, c34 = 0, c35 = 0, c36 = 0, c37 = 0, c38 = 0, c39 = 0, c40 = 0, c41 = 0, c42 = 0, c43 = 0, c44 = 0, c45 = 0, c46 = 0, c47 = 0, c48 = 0, c49 = 0, c50 = 0, c51 = 0, c52 = 0, c53 = 0, c54 = 0, c55 = 0, c56 = 0, c57 = 0, c58 = 0, c59 = 0, c60 = 0, c61 = 0, c62 = 0, c63 = 0;
    for (int p = 0; p < K; p++) {
        float a0 = a[0 * lda + p];
        float a1 = a[1 * lda + p];
        float a2 = a[2 * lda + p];
        float a3 = a[3 * lda + p];
        float a4 = a[4 * lda + p];
        float a5 = a[5 * lda + p];
        float a6 = a[6 * lda + p];
        float a7 = a[7 * lda + p];
        float b0 = b[p * ldb + 0];
        float b1 = b[p * ldb + 1];
        float b2 = b[p * ldb + 2];
        float b3 = b[p * ldb + 3];
        float b4 = b[p * ldb + 4];
        float b5 = b[p * ldb + 5];
        float b6 = b[p * ldb + 6];
        float b7 = b[p * ldb + 7];
        c0 += a0 * b0;
        c1 += a0 * b1;
        c2 += a0 * b2;
        c3 += a0 * b3;
        c4 += a0 * b4;
        c5 += a0 * b5;
        c6 += a0 * b6;
        c7 += a0 * b7;
        c8 += a1 * b0;
        c9 += a1 * b1;
        c10 += a1 * b2;
        c11 += a1 * b3;
        c12 += a1 * b4;
        c13 += a1 * b5;
        c14 += a1 * b6;
        c15 += a1 * b7;
        c16 += a2 * b0;
        c17 += a2 * b1;
        c18 += a2 * b2;
        c19 += a2 * b3;
        c20 += a2 * b4;
        c21 += a2 * b5;
        c22 += a2 * b6;
        c23 += a2 * b7;
        c24 += a3 * b0;
        c25 += a3 * b1;
        c26 += a3 * b2;
        c27 += a3 * b3;
        c28 += a3 * b4;
        c29 += a3 * b5;
        c30 += a3 * b6;
        c31 += a3 * b7;
        c32 += a4 * b0;
        c33 += a4 * b1;
        c34 += a4 * b2;
        c35 += a4 * b3;
        c36 += a4 * b4;
        c37 += a4 * b5;
        c38 += a4 * b6;
        c39 += a4 * b7;
        c40 += a5 * b0;
        c41 += a5 * b1;
        c42 += a5 * b2;
        c43 += a5 * b3;
        c44 += a5 * b4;
        c45 += a5 * b5;
        c46 += a5 * b6;
        c47 += a5 * b7;
        c48 += a6 * b0;
        c49 += a6 * b1;
        c50 += a6 * b2;
        c51 += a6 * b3;
        c52 += a6 * b4;
        c53 += a6 * b5;
        c54 += a6 * b6;
        c55 += a6 * b7;
        c56 += a7 * b0;
        c57 += a7 * b1;
        c58 += a7 * b2;
        c59 += a7 * b3;
        c60 += a7 * b4;
        c61 += a7 * b5;
        c62 += a7 * b6;
        c63 += a7 * b7;
    }
    c[0 * ldc + 0] = c0;
    c[0 * ldc + 1] = c1;
    c[0 * ldc + 2] = c2;
    c[0 * ldc + 3] = c3;
    c[0 * ldc + 4] = c4;
    c[0 * ldc + 5] = c5;
    c[0 * ldc + 6] = c6;
    c[0 * ldc + 7] = c7;
    c[1 * ldc + 0] = c8;
    c[1 * ldc + 1] = c9;
    c[1 * ldc + 2] = c10;
    c[1 * ldc + 3] = c11;
    c[1 * ldc + 4] = c12;
    c[1 * ldc + 5] = c13;
    c[1 * ldc + 6] = c14;
    c[1 * ldc + 7] = c15;
    c[2 * ldc + 0] = c16;
    c[2 * ldc + 1] = c17;
    c[2 * ldc + 2] = c18;
    c[2 * ldc + 3] = c19;
    c[2 * ldc + 4] = c20;
    c[2 * ldc + 5] = c21;
    c[2 * ldc + 6] = c22;
    c[2 * ldc + 7] = c23;
    c[3 * ldc + 0] = c24;
    c[3 * ldc + 1] = c25;
    c[3 * ldc + 2] = c26;
    c[3 * ldc + 3] = c27;
    c[3 * ldc + 4] = c28;
    c[3 * ldc + 5] = c29;
    c[3 * ldc + 6] = c30;
    c[3 * ldc + 7] = c31;
    c[4 * ldc + 0] = c32;
    c[4 * ldc + 1] = c33;
    c[4 * ldc + 2] = c34;
    c[4 * ldc + 3] = c35;
    c[4 * ldc + 4] = c36;
    c[4 * ldc + 5] = c37;
    c[4 * ldc + 6] = c38;
    c[4 * ldc + 7] = c39;
    c[5 * ldc + 0] = c40;
    c[5 * ldc + 1] = c41;
    c[5 * ldc + 2] = c42;
    c[5 * ldc + 3] = c43;
    c[5 * ldc + 4] = c44;
    c[5 * ldc + 5] = c45;
    c[5 * ldc + 6] = c46;
    c[5 * ldc + 7] = c47;
    c[6 * ldc + 0] = c48;
    c[6 * ldc + 1] = c49;
    c[6 * ldc + 2] = c50;
    c[6 * ldc + 3] = c51;
    c[6 * ldc + 4] = c52;
    c[6 * ldc + 5] = c53;
    c[6 * ldc + 6] = c54;
    c[6 * ldc + 7] = c55;
    c[7 * ldc + 0] = c56;
    c[7 * ldc + 1] = c57;
    c[7 * ldc + 2] = c58;
    c[7 * ldc + 3] = c59;
    c[7 * ldc + 4] = c60;
    c[7 * ldc + 5] = c61;
    c[7 * ldc + 6] = c62;
    c[7 * ldc + 7] = c63;
}

void sgemm_full_blocked_8x8_prefetch(int M, int N, int K,
                      const float *a, const float *b, float *c) {

    for (int i = 0; i < M; i += 8) {
        int m_step = (M - i < 8) ? (M - i) : 8;
        for (int j = 0; j < N; j += 8) {
            int n_step = (N - j < 8) ? (N - j) : 8;
            if (m_step == 8 && n_step == 8) {
                for (int p = 0; p < K; p++) {
                    __builtin_prefetch(&a[(i + p) * K], 0, 3);
                    __builtin_prefetch(&b[(p) * N + j], 0, 3);
                }
                sgemm_micro_8x8_varK(K, &a[i * K], K, &b[j], N, &c[i * N + j], N);
            }
        }
    }
}
