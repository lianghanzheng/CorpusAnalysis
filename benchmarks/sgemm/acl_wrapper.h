#ifndef ACL_WRAPPER_H
#define ACL_WRAPPER_H

#ifdef __cplusplus
extern "C" {
#endif

void acl_sgemm_wrapper(int M, int N, int K,
                       const float *A, const float *B, float *C);

#ifdef __cplusplus
}
#endif

#endif
