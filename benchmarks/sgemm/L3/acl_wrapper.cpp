// C wrapper for ARM Compute Library NEGEMM.
// Compiled as C++ and linked with libarm_compute.

#include "acl_wrapper.h"
#include "arm_compute/core/Types.h"
#include "arm_compute/runtime/NEON/functions/NEGEMM.h"
#include "arm_compute/runtime/Tensor.h"
#include "arm_compute/runtime/TensorAllocator.h"
#include <string.h>

extern "C" void acl_sgemm_wrapper(int M, int N, int K,
                                  const float *A, const float *B, float *C) {
    using namespace arm_compute;

    Tensor a, b, c;
    a.allocator()->init(TensorInfo(TensorShape((unsigned long)K, (unsigned long)M), 1, DataType::F32));
    b.allocator()->init(TensorInfo(TensorShape((unsigned long)N, (unsigned long)K), 1, DataType::F32));
    c.allocator()->init(TensorInfo(TensorShape((unsigned long)N, (unsigned long)M), 1, DataType::F32));

    NEGEMM gemm;
    gemm.configure(&a, &b, nullptr, &c, 1.0f, 0.0f);

    a.allocator()->allocate();
    b.allocator()->allocate();
    c.allocator()->allocate();

    memcpy(a.buffer(), A, sizeof(float) * M * K);
    memcpy(b.buffer(), B, sizeof(float) * K * N);

    gemm.run();

    memcpy(C, c.buffer(), sizeof(float) * M * N);
}
