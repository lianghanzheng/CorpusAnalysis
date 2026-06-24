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


    def test_openblas_sgemm_full_naive_fallback(self):
        func = self.compile_and_load(
            "L0/3_full_kernel/openblas_sgemm_full_naive_fallback.c",
            "sgemm_full_naive_openblas_fallback",
            [
                ctypes.c_long, ctypes.c_long, ctypes.c_long,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
                ctypes.c_float,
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
                    M, N, K,
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), M,
                    1.5,
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), K,
                    1.0,
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), M,
                )

                assert_allclose(
                    C, expected,
                    msg=f"openblas naive fallback M={M} N={N} K={K}",
                )


class L1Tests(CompilerSourceTestCase):
    """Tests for lightly-intervened full kernels."""

    def test_netlib_sgemm_full_reference_axpy(self):
        func = self.compile_and_load(
            "L1/3_full_kernel/netlib_sgemm_full_reference_axpy.c",
            "sgemm_full_reference_axpy",
            [
                ctypes.c_int, ctypes.c_int, ctypes.c_int,
                ctypes.c_float, ctypes.c_float,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
            ],
        )

        for M, N, K in [(4, 5, 6), (8, 8, 8), (1, 7, 3), (35, 35, 70)]:
            with self.subTest(M=M, N=N, K=K):
                A = generate_random_matrix(M, K, seed=1)
                B = generate_random_matrix(K, N, seed=2)
                C = generate_random_matrix(M, N, seed=3)
                expected = 1.5 * (A @ B) + 1.0 * C

                func(
                    M, N, K, 1.5, 1.0,
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), K,
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                )

                np.testing.assert_allclose(
                    C, expected,
                    rtol=1e-4, atol=1e-5,
                    err_msg=f"netlib axpy M={M} N={N} K={K}",
                )

    def test_handcrafted_sgemm_full_blocked_no_pack(self):
        func = self.compile_and_load(
            "L1/3_full_kernel/handcrafted_sgemm_full_blocked_no_pack.c",
            "sgemm_full_blocked_no_pack",
            [
                ctypes.c_int, ctypes.c_int, ctypes.c_int,
                ctypes.c_float, ctypes.c_float,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
            ],
        )

        # Dimensions that cross block boundaries (BLOCK_M=32, BLOCK_N=32, BLOCK_K=32)
        # and small edge cases.
        for M, N, K in [(4, 5, 6), (8, 8, 8), (1, 7, 3), (35, 35, 70), (66, 65, 65)]:
            with self.subTest(M=M, N=N, K=K):
                A = generate_random_matrix(M, K, seed=1)
                B = generate_random_matrix(K, N, seed=2)
                C = generate_random_matrix(M, N, seed=3)
                expected = 1.5 * (A @ B) + 1.0 * C

                func(
                    M, N, K, 1.5, 1.0,
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), K,
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                )

                np.testing.assert_allclose(
                    C, expected,
                    rtol=1e-4, atol=1e-5,
                    err_msg=f"blocked no pack M={M} N={N} K={K}",
                )

    def test_handcrafted_sgemm_full_blocked_goto(self):
        func = self.compile_and_load(
            "L1/3_full_kernel/handcrafted_sgemm_full_blocked_goto.c",
            "sgemm_full_blocked_goto",
            [
                ctypes.c_int, ctypes.c_int, ctypes.c_int,
                ctypes.c_float, ctypes.c_float,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
                ctypes.POINTER(ctypes.c_float), ctypes.c_int,
            ],
        )

        # Include dimensions that cross block boundaries (MC=64, NC=64, KC=128)
        # and small edge cases.
        for M, N, K in [(4, 5, 6), (8, 8, 8), (1, 7, 3), (35, 35, 70), (33, 65, 129)]:
            with self.subTest(M=M, N=N, K=K):
                A = generate_random_matrix(M, K, seed=1)
                B = generate_random_matrix(K, N, seed=2)
                C = generate_random_matrix(M, N, seed=3)
                expected = 1.5 * (A @ B) + 1.0 * C

                func(
                    M, N, K, 1.5, 1.0,
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), K,
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                )

                np.testing.assert_allclose(
                    C, expected,
                    rtol=1e-4, atol=1e-5,
                    err_msg=f"blocked goto M={M} N={N} K={K}",
                )


class L2Tests(CompilerSourceTestCase):
    """Tests for moderately-intervened full kernels and their building blocks."""

    def test_blis_sgemm_full_ref(self):
        func = self.compile_and_load(
            "L2/3_full_kernel/blis_sgemm_full_ref.c",
            "bli_sgemm_full_ref",
            [
                ctypes.c_long, ctypes.c_long, ctypes.c_long,
                ctypes.c_float, ctypes.c_float,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
                ctypes.POINTER(ctypes.c_float), ctypes.c_long,
            ],
        )

        for M, N, K in [(4, 5, 6), (8, 12, 8), (1, 7, 3), (35, 35, 70), (33, 65, 129)]:
            with self.subTest(M=M, N=N, K=K):
                A = generate_random_matrix(M, K, seed=1)
                B = generate_random_matrix(K, N, seed=2)
                C = generate_random_matrix(M, N, seed=3)
                expected = 1.5 * (A @ B) + 1.0 * C

                func(
                    M, N, K, 1.5, 1.0,
                    C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                    A.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), K,
                    B.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), N,
                )

                np.testing.assert_allclose(
                    C, expected,
                    rtol=1e-4, atol=1e-5,
                    err_msg=f"blis full ref M={M} N={N} K={K}",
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
