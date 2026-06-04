// Unrolled sgemm — explicitly unroll inner K loop for compiler
// Gives compiler maximum ILP exposure
void sgemm_unrolled(int M, int N, int K,
                    float *a, float *b, float *c) {
  for (int i = 0; i < M; i++) {
  for (int j = 0; j < N; j++) {
    float sum0 = 0, sum1 = 0, sum2 = 0, sum3 = 0;
    int p = 0;
    for (; p + 3 < K; p += 4) {
      sum0 += a[i * K + p + 0] * b[(p + 0) * N + j];
      sum1 += a[i * K + p + 1] * b[(p + 1) * N + j];
      sum2 += a[i * K + p + 2] * b[(p + 2) * N + j];
      sum3 += a[i * K + p + 3] * b[(p + 3) * N + j];
    }
    for (; p < K; p++) {
      sum0 += a[i * K + p] * b[p * N + j];
    }
    c[i * N + j] = sum0 + sum1 + sum2 + sum3;
  }}
}
