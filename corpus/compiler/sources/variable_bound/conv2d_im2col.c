// Conv2D via im2col — transforms convolution to GEMM
// Compiler must autovectorize the matrix multiply path
void conv2d_im2col(int N, int H, int W, int C, int K,
                   int R, int S, int stride,
                   float *input, float *weight, float *output) {
  int H_out = (H - R) / stride + 1;
  int W_out = (W - S) / stride + 1;
  for (int n = 0; n < N; n++) {
  for (int k = 0; k < K; k++) {
  for (int y = 0; y < H_out; y++) {
  for (int x = 0; x < W_out; x++) {
    float sum = 0;
    for (int c = 0; c < C; c++) {
    for (int r = 0; r < R; r++) {
        for (int s = 0; s < S; s++) {
          sum += input[n*H*W*C + (y*stride+r)*W*C + (x*stride+s)*C + c]
                      * weight[k*R*S*C + r*S*C + s*C + c];
        }
    }}
    output[n*H_out*W_out*K + y*W_out*K + x*K + k] = sum;
  }}}}
}
