// Naive 3-loop sgemm — no tiling, no unrolling
// Compiler must discover all optimization opportunities
void sgemm_naive(int M, int N, int K,
                 float *a, float *b, float *c) {
  for (int i = 0; i < M; i++) {
  for (int j = 0; j < N; j++) {
    float sum = 0;
    for (int p = 0; p < K; p++) {
        sum += a[i * K + p] * b[p * N + j];
    }
    c[i * N + j] = sum;
  }}
}
