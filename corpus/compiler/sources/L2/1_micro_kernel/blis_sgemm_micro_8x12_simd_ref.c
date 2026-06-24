// 层级: 1_micro_kernel
// 来源: BLIS ref_kernels/3/bli_gemm_ref.c 后半段（简化改编）
// 干预等级: L2
// 信息注入位置: 构建宏（MR=8, NR=12）+ 源码内 #pragma omp simd
// 角色: 8x12 微内核，编译期 tile shape，向量化提示
// 专家对应: BLIS 参考微内核（simd 版本）
// 布局: A 为 Kx8 行优先（rs_a=1, cs_a=8），B 为 Kx12 行优先（rs_b=12, cs_b=1），C 为 8x12 行优先
// 说明: 标准 C，含 #pragma omp simd，无 intrinsics

#include "../blis_minimal.h"

#define MR 8
#define NR 12

void bli_sgemm_8x12_simd_ref(
    dim_t m,
    dim_t n,
    dim_t k,
    const void* alpha0,
    const void* a0,
    const void* b0,
    const void* beta0,
    void* c0,
    inc_t rs_c,
    inc_t cs_c,
    const auxinfo_t* data,
    const cntx_t* cntx
)
{
    (void)data;
    (void)cntx;

    const float* alpha = alpha0;
    const float* a = a0;
    const float* b = b0;
    const float* beta = beta0;
    float* c = c0;

    const dim_t rs_a = 1;
    const dim_t cs_a = MR;
    const dim_t rs_b = NR;
    const dim_t cs_b = 1;

    float ab[MR * NR];
    const dim_t rs_ab = 1;
    const dim_t cs_ab = MR;

    for (dim_t i = 0; i < MR * NR; ++i)
    {
        ab[i] = 0.0f;
    }

    for (dim_t l = 0; l < k; ++l)
    {
        float* abij = ab;

        #pragma omp simd
        for (dim_t j = 0; j < NR; ++j)
        {
            float bj = b[j * cs_b];

            #pragma omp simd
            for (dim_t i = 0; i < MR; ++i)
            {
                float ai = a[i * rs_a];
                abij[i * rs_ab] += ai * bj;
            }
            abij += MR;
        }

        a += cs_a;
        b += rs_b;
    }

    #pragma omp simd
    for (dim_t i = 0; i < MR * NR; ++i)
    {
        ab[i] *= *alpha;
    }

    if (*beta == 0.0f)
    {
        for (dim_t j = 0; j < n && j < NR; ++j)
        {
            for (dim_t i = 0; i < m && i < MR; ++i)
            {
                c[i * rs_c + j * cs_c] = ab[i * rs_ab + j * cs_ab];
            }
        }
    }
    else
    {
        for (dim_t j = 0; j < n && j < NR; ++j)
        {
            for (dim_t i = 0; i < m && i < MR; ++i)
            {
                c[i * rs_c + j * cs_c] = c[i * rs_c + j * cs_c] * (*beta)
                                         + ab[i * rs_ab + j * cs_ab];
            }
        }
    }
}
