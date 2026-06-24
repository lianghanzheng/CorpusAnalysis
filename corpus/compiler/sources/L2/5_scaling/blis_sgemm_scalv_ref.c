// 层级: 5_scaling
// 来源: BLIS ref_kernels/1/bli_scalv_ref.c（简化改编）
// 干预等级: L2
// 信息注入位置: 源码内（PRAGMA_SIMD 向量化提示）
// 角色: C = alpha * C
// 专家对应: BLIS scalv 参考实现
// 布局: 一维向量，incx 步长
// 说明: 标准 C，含 #pragma omp simd，无 intrinsics

#include "../blis_minimal.h"

void bli_sscalv_ref(
    conj_t  conjalpha,
    dim_t   n,
    const void*   alpha0,
    void*   x0,
    inc_t incx,
    const cntx_t* cntx
)
{
    (void)conjalpha;
    (void)cntx;

    const float* alpha = alpha0;
    float* x = x0;

    if (n <= 0) return;
    if (*alpha == 1.0f) return;

    float alpha_conj = *alpha;

    if (incx == 1)
    {
        #pragma omp simd
        for (dim_t i = 0; i < n; ++i)
        {
            x[i] *= alpha_conj;
        }
    }
    else
    {
        for (dim_t i = 0; i < n; ++i)
        {
            *x *= alpha_conj;
            x += incx;
        }
    }
}
