// 层级: 4_packing
// 来源: BLIS ref_kernels/1m/bli_packm_cxk_ref.c（简化改编）
// 干预等级: L2
// 信息注入位置: 构建宏（MR=8）+ 源码内 #pragma omp simd
// 角色: 将 A 的 cdim x n 子块打包为 packed panel（width=8）
// 专家对应: BLIS packm_cxk 参考实现
// 布局: 输入 A 为列优先（inca=1, lda=cdim），输出 P 为 packed Kx8 行优先
// 说明: 标准 C，含 #pragma omp simd，无 intrinsics

#include "../blis_minimal.h"

#define MR 8

void bli_spackm_cxk_8_ref(
    conj_t  conja,
    dim_t   cdim,
    dim_t   cdim_max,
    dim_t   n,
    const void*   kappa,
    const void*   a,
    inc_t   inca,
    inc_t   lda,
    void*   p,
    inc_t   ldp,
    const void*   params,
    const cntx_t* cntx
)
{
    (void)conja;
    (void)cdim_max;
    (void)kappa;
    (void)params;
    (void)cntx;

    const float* alpha1 = a;
    float* pi1 = p;

    for (dim_t k = n; k > 0; --k)
    {
        #pragma omp simd
        for (dim_t mn = 0; mn < MR; ++mn)
        {
            if (mn < cdim)
                pi1[mn] = alpha1[mn * inca];
            else
                pi1[mn] = 0.0f;
        }

        alpha1 += lda;
        pi1 += ldp;
    }
}
