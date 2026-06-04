// Tiled sgemm — gives compiler locality hints
// Expect autovectorization of inner tile multiply
#define TILE 32

void sgemm_tiled(int M, int N, int K,
                 float *a, float *b, float *c) {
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
  }}}}}
}
