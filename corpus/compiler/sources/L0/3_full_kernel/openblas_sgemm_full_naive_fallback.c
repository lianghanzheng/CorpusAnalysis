/***************************************************************************
Copyright (c) 2020, The OpenBLAS Project
All rights reserved.
Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:
1. Redistributions of source code must retain the above copyright
notice, this list of conditions and the following disclaimer.
2. Redistributions in binary form must reproduce the above copyright
notice, this list of conditions and the following disclaimer in
the documentation and/or other materials provided with the
distribution.
3. Neither the name of the OpenBLAS project nor the names of
its contributors may be used to endorse or promote products
derived from this software without specific prior written permission.
THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
ARE DISCLAIMED. IN NO EVENT SHALL THE OPENBLAS PROJECT OR CONTRIBUTORS BE
LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*****************************************************************************/
// 层级: 3_full_kernel
// 来源: OpenBLAS kernel/generic/gemm_small_matrix_kernel_nn.c
// 干预等级: L0-fallback
// 信息注入位置: 无（零干预，保留生产库函数签名与列优先布局）
// 角色: 完整 SGEMM，朴素三重循环，作为生产库 fallback 的 L0 对照
// 专家对应: OpenBLAS sgemm_small_matrix_kernel_nn
// 布局: A、B、C 均为列优先
// 说明: 纯 C，无 intrinsics； loop structure 为 dot-product 归约

#include "../../openblas_minimal.h"

#define CNAME sgemm_full_naive_openblas_fallback

#ifdef B0
int CNAME(BLASLONG M, BLASLONG N, BLASLONG K, IFLOAT * A, BLASLONG lda, FLOAT alpha, IFLOAT * B, BLASLONG ldb, FLOAT * C, BLASLONG ldc)
#else
int CNAME(BLASLONG M, BLASLONG N, BLASLONG K, IFLOAT * A, BLASLONG lda, FLOAT alpha, IFLOAT * B, BLASLONG ldb, FLOAT beta, FLOAT * C, BLASLONG ldc)
#endif
{
	//naive implemtation
	//Column major

	BLASLONG i,j,k;
	FLOAT result=0.0;

	for(i=0; i<M; i++){
		for(j=0; j<N; j++){
			result=0.0;
			for(k=0; k<K; k++){
				result += A[i+k*lda] * B[k+j*ldb];
			}
#ifdef B0
			C[i+j*ldc]=alpha * result;
#else
			C[i+j*ldc]=C[i+j*ldc] * beta + alpha * result;
#endif
		}
	}
	return 0;
}
