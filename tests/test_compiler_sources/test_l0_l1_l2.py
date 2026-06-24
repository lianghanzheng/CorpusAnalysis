"""Numerical correctness tests for L0, L1, and L2 real-world sources."""

import ctypes

import numpy as np

from tests.test_compiler_sources.utils import (
    CompilerSourceTestCase,
    assert_allclose,
    generate_random_matrix,
)


def generate_col_major_matrix(rows, cols, seed=None):
    """Return a float32 column-major random matrix."""
    return np.asfortranarray(generate_random_matrix(rows, cols, seed=seed))


class L0Tests(CompilerSourceTestCase):
    """Tests for zero-intervention sources."""

    def test_polybench_sgemm_full_naive(self):
        func = self.compile_and_load(
            "L0/3_full_kernel/polybench_sgemm_full_naive.c",
            "sgemm_full_naive_polybench",
            [
                ctypes.c_int, ctypes.c_int, ctypes.c_int,
                ctypes.c_float, ctypes.c_float,
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
            ],
        )

        for M, N, K in [(4, 5, 6), (8, 8, 8), (1, 7, 3)]:
            with self.subTest(M=M, N=N, K=K):
                A = generate_random_matrix(M, K, seed=1)
                B = generate_random_matrix(K, N, seed=2)
                C = generate_random_matrix(M, N, seed=3)
                expected = 1.5 * (A @ B) + 1.2 * C

                func(
                    M, N, K, 1.5, 1.2,
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                )

                assert_allclose(C, expected, msg=f"polybench naive M={M} N={N} K={K}")


class L1Tests(CompilerSourceTestCase):
    """Tests for lightly-intervened production-library fallbacks."""

    def test_openblas_sgemm_beta(self):
        func = self.compile_and_load(
            "L1/5_scaling/openblas_sgemm_beta.c",
            "sgemm_beta",
            [
                ctypes.c_long, ctypes.c_long, ctypes.c_long,
                ctypes.c_float,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
            ],
        )

        for M, N, ldc in [(3, 5, 7), (8, 8, 8), (1, 1, 1)]:
            for beta in [0.0, 0.5, 1.0, 2.0]:
                with self.subTest(M=M, N=N, ldc=ldc, beta=beta):
                    C = generate_col_major_matrix(ldc, N, seed=M + N)
                    expected = C.copy()
                    expected[:M, :N] *= beta

                    func(
                        M, N, 0, beta,
                        None, 0, None, 0,
                        C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), ldc,
                    )

                    assert_allclose(
                        C, expected,
                        msg=f"openblas beta M={M} N={N} ldc={ldc} beta={beta}",
                    )

    def test_openblas_sgemm_micro_2x2(self):
        func = self.compile_and_load(
            "L1/1_micro_kernel/openblas_sgemm_micro_2x2.c",
            "sgemm_micro_2x2",
            [
                ctypes.c_long, ctypes.c_long, ctypes.c_long,
                ctypes.c_float,
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
            ],
        )

        for K in [1, 3, 4, 7, 8]:
            with self.subTest(K=K):
                M, N = 2, 2
                A_full = generate_random_matrix(M, K, seed=1)
                B_full = generate_random_matrix(K, N, seed=2)
                # OpenBLAS 2x2 micro-kernel accumulates into C (no beta argument).
                C = np.zeros((M, N), dtype=np.float32, order='F')
                expected = A_full @ B_full

                # OpenBLAS 2x2 micro-kernel expects packed panels:
                # A: K panels of M rows (column-major MxK) -> A.T row-major flattened.
                # B: K pairs of N columns (blocked by column pairs) -> for N=2 this
                #    is identical to KxN row-major flattened.
                A_panel = np.ascontiguousarray(A_full.T).reshape(-1)
                B_panel = np.ascontiguousarray(B_full).reshape(-1)

                func(
                    M, N, K, 1.0,
                    A_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    B_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), M,
                )

                assert_allclose(C, expected, msg=f"openblas micro2x2 K={K}")

    def test_openblas_sgemm_small_matrix_kernel_nn(self):
        func = self.compile_and_load(
            "L1/3_full_kernel/openblas_sgemm_small_matrix_kernel_nn.c",
            "sgemm_small_matrix_kernel_nn",
            [
                ctypes.c_long, ctypes.c_long, ctypes.c_long,
                ctypes.c_float,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
                ctypes.c_float,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
            ],
        )

        for M, N, K in [(3, 4, 5), (6, 6, 6), (1, 8, 7)]:
            with self.subTest(M=M, N=N, K=K):
                A = generate_col_major_matrix(M, K, seed=1)
                B = generate_col_major_matrix(K, N, seed=2)
                C = generate_col_major_matrix(M, N, seed=3)
                expected = 1.5 * (A @ B) + 1.0 * C

                func(
                    M, N, K, 1.5,
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), M,
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), K,
                    1.0,
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), M,
                )

                assert_allclose(
                    C, expected,
                    msg=f"openblas small matrix M={M} N={N} K={K}",
                )


class L2Tests(CompilerSourceTestCase):
    """Tests for moderately-intervened reference implementations."""

    def test_blis_sgemm_scalv_ref(self):
        func = self.compile_and_load(
            "L2/5_scaling/blis_sgemm_scalv_ref.c",
            "bli_sscalv_ref",
            [
                ctypes.c_int, ctypes.c_long,
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.c_long,
                ctypes.POINTER(ctypes.c_void_p),
            ],
        )

        for n, incx in [(16, 1), (7, 1), (10, 2)]:
            for alpha in [0.0, 0.5, 1.0, 2.0]:
                with self.subTest(n=n, incx=incx, alpha=alpha):
                    x = generate_random_matrix(1, n * incx, seed=n).reshape(-1)
                    expected = x.copy()
                    for i in range(n):
                        expected[i * incx] *= alpha

                    alpha_f = np.array(alpha, dtype=np.float32)
                    func(
                        0, n,
                        alpha_f.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                        x.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                        incx,
                        None,
                    )

                    assert_allclose(
                        x, expected,
                        msg=f"blis scalv n={n} incx={incx} alpha={alpha}",
                    )

    def test_blis_sgemm_micro_gen_ref(self):
        func = self.compile_and_load(
            "L2/1_micro_kernel/blis_sgemm_micro_gen_ref.c",
            "bli_sgemm_gen_ref",
            [
                ctypes.c_long, ctypes.c_long, ctypes.c_long,
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.c_long, ctypes.c_long,
                ctypes.POINTER(ctypes.c_void_p),
                ctypes.POINTER(ctypes.c_void_p),
            ],
        )

        for M, N, K in [(2, 3, 4), (4, 4, 4), (1, 5, 6)]:
            with self.subTest(M=M, N=N, K=K):
                A = generate_random_matrix(M, K, seed=1)
                B = generate_random_matrix(K, N, seed=2)
                # Kernel expects A as KxM row-major panel and C as column-major.
                A_panel = np.ascontiguousarray(A.T)
                C = np.zeros((M, N), dtype=np.float32, order='F')
                expected = A @ B

                func(
                    M, N, K,
                    np.array(1.0, dtype=np.float32).ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    A_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    np.array(0.0, dtype=np.float32).ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    1, M,
                    None, None,
                )

                assert_allclose(
                    C, expected,
                    msg=f"blis gemm_gen M={M} N={N} K={K}",
                )

    def test_blis_sgemm_micro_8x12_simd_ref(self):
        func = self.compile_and_load(
            "L2/1_micro_kernel/blis_sgemm_micro_8x12_simd_ref.c",
            "bli_sgemm_8x12_simd_ref",
            [
                ctypes.c_long, ctypes.c_long, ctypes.c_long,
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.c_long, ctypes.c_long,
                ctypes.POINTER(ctypes.c_void_p),
                ctypes.POINTER(ctypes.c_void_p),
            ],
        )

        for K in [4, 8, 11]:
            with self.subTest(K=K):
                M, N = 8, 12
                A = generate_random_matrix(M, K, seed=1)
                B = generate_random_matrix(K, N, seed=2)
                # Kernel expects A as KxM row-major panel and C as column-major.
                A_panel = np.ascontiguousarray(A.T)
                C = np.zeros((M, N), dtype=np.float32, order='F')
                expected = A @ B

                func(
                    M, N, K,
                    np.array(1.0, dtype=np.float32).ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    A_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    np.array(0.0, dtype=np.float32).ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    1, M,
                    None, None,
                )

                assert_allclose(
                    C, expected,
                    msg=f"blis 8x12 simd K={K}",
                )

    def test_blis_sgemm_packm_cxk_8_ref(self):
        func = self.compile_and_load(
            "L2/4_packing/blis_sgemm_packm_cxk_8_ref.c",
            "bli_spackm_cxk_8_ref",
            [
                ctypes.c_int, ctypes.c_long, ctypes.c_long,
                ctypes.c_long,
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.c_long, ctypes.c_long,
                ctypes.POINTER(ctypes.c_float),
                ctypes.c_long,
                ctypes.POINTER(ctypes.c_void_p),
                ctypes.POINTER(ctypes.c_void_p),
            ],
        )

        for cdim, n in [(5, 7), (8, 10), (3, 4)]:
            with self.subTest(cdim=cdim, n=n):
                # BLIS packm expects A in column-major layout (lda = cdim).
                A = generate_col_major_matrix(cdim, n, seed=1)
                P = np.zeros((n, 8), dtype=np.float32)

                func(
                    0, cdim, 8, n,
                    None,
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    1, cdim,
                    P.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    8,
                    None, None,
                )

                expected = np.zeros((n, 8), dtype=np.float32)
                for k in range(n):
                    for i in range(min(cdim, 8)):
                        expected[k, i] = A[i, k]

                assert_allclose(
                    P, expected,
                    msg=f"blis packm cdim={cdim} n={n}",
                )
