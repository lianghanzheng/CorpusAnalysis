// sgemm with restrict + alignment hints — tests whether better aliasing info
// allows LLVM to produce more expert-like code structure
void sgemm_restrict(int M, int N, int K,
                    float *restrict a,
                    float *restrict b,
                    float *restrict c) {
  for (int i = 0; i < M; i++) {
  for (int j = 0; j < N; j++) {
    float sum = 0;
    for (int p = 0; p < K; p++) {
      sum += a[i * K + p] * b[p * N + j];
    }
    c[i * N + j] = sum;
  }}
}
