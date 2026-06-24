// 层级: 1_micro_kernel
// 来源: BLIS ref_kernels/3/bli_gemm_ref.c 前半段 gemm_gen（简化改编）
// 干预等级: L2
// 信息注入位置: 无 tile shape 常量，循环边界为运行时变量
// 角色: 通用 MxN 微内核，运行时 MR/NR
// 专家对应: BLIS 参考微内核
// 布局: A 为 KxM 行优先（rs_a=1, cs_a=m），B 为 KxN 行优先（rs_b=n, cs_b=1），C 为 MxN 行优先
// 说明: 标准 C，无 intrinsics

#include "../blis_minimal.h"

void bli_sgemm_gen_ref(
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
    const dim_t cs_a = m;
    const dim_t rs_b = n;
    const dim_t cs_b = 1;

    float ab[16 * 16];
    const dim_t rs_ab = 1;
    const dim_t cs_ab = m;

    for (dim_t i = 0; i < m * n; ++i)
    {
        ab[i] = 0.0f;
    }

    for (dim_t l = 0; l < k; ++l)
    {
        float* abij = ab;

        for (dim_t j = 0; j < n; ++j)
        {
            float bj = b[j * cs_b];

            for (dim_t i = 0; i < m; ++i)
            {
                float ai = a[i * rs_a];
                *abij += ai * bj;
                abij += rs_ab;
            }
        }

        a += cs_a;
        b += rs_b;
    }

    for (dim_t i = 0; i < m * n; ++i)
    {
        ab[i] *= *alpha;
    }

    if (*beta == 0.0f)
    {
        for (dim_t j = 0; j < n; ++j)
        {
            for (dim_t i = 0; i < m; ++i)
            {
                c[i * rs_c + j * cs_c] = ab[i * rs_ab + j * cs_ab];
            }
        }
    }
    else
    {
        for (dim_t j = 0; j < n; ++j)
        {
            for (dim_t i = 0; i < m; ++i)
            {
                c[i * rs_c + j * cs_c] = c[i * rs_c + j * cs_c] * (*beta)
                                         + ab[i * rs_ab + j * cs_ab];
            }
        }
    }
}
