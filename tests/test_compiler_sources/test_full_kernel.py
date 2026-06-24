"""Numerical correctness tests for 3_full_kernel/ sources."""

import ctypes

import numpy as np

from tests.test_compiler_sources.utils import (
    CompilerSourceTestCase,
    assert_allclose,
    generate_random_matrix,
)


class FullKernelTests(CompilerSourceTestCase):
    """Tests for complete GEMM implementations."""

    def _test_full_kernel(self, src_name, func_name, test_cases):
        """Helper to test a full GEMM kernel."""
        argtypes = [
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
        ]
        func = self.compile_and_load(
            f"L3/3_full_kernel/{src_name}", func_name, argtypes
        )

        for M, N, K in test_cases:
            with self.subTest(func=func_name, M=M, N=N, K=K):
                A = generate_random_matrix(M, K, seed=K)
                B = generate_random_matrix(K, N, seed=K + 1000)
                C = np.zeros((M, N), dtype=np.float32)

                a_ptr = A.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                b_ptr = B.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                c_ptr = C.ctypes.data_as(ctypes.POINTER(ctypes.c_float))

                func(M, N, K, a_ptr, b_ptr, c_ptr)

                expected = A @ B
                assert_allclose(C, expected, msg=f"{func_name} M={M} N={N} K={K}")

    def test_sgemm_full_naive(self):
        self._test_full_kernel(
            "sgemm_full_naive.c",
            "sgemm_full_naive",
            [(1, 1, 1), (4, 5, 6), (8, 8, 8), (8, 16, 7)],
        )

    def test_sgemm_full_tiled(self):
        self._test_full_kernel(
            "sgemm_full_tiled.c",
            "sgemm_full_tiled",
            [(1, 1, 1), (4, 5, 6), (8, 8, 8), (8, 16, 7), (33, 35, 31)],
        )

    def test_sgemm_full_blocked_8x8(self):
        # blocked_8x8 only processes tiles where m_step == 8 and n_step == 8.
        self._test_full_kernel(
            "sgemm_full_blocked_8x8.c",
            "sgemm_full_blocked_8x8",
            [(8, 8, 8), (8, 16, 7), (16, 16, 15)],
        )

    def test_sgemm_full_blocked_8x8_restrict(self):
        self._test_full_kernel(
            "sgemm_full_blocked_8x8_restrict.c",
            "sgemm_full_blocked_8x8_restrict",
            [(8, 8, 8), (8, 16, 7), (16, 16, 15)],
        )

    def test_sgemm_full_blocked_8x8_prefetch(self):
        self._test_full_kernel(
            "sgemm_full_blocked_8x8_prefetch.c",
            "sgemm_full_blocked_8x8_prefetch",
            [(8, 8, 8), (8, 16, 7), (16, 16, 15)],
        )

    def test_sgemm_full_blocked_6x16(self):
        # blocked_6x16 requires M multiple of 6 and N multiple of 16.
        self._test_full_kernel(
            "sgemm_full_blocked_6x16.c",
            "sgemm_full_blocked_6x16",
            [(6, 16, 8), (12, 32, 7), (6, 16, 15)],
        )
