"""Numerical correctness tests for 2_tile_kernel/ sources."""

import ctypes

import numpy as np

from tests.test_compiler_sources.utils import (
    CompilerSourceTestCase,
    assert_allclose,
    generate_random_matrix,
    panel_a,
    panel_b,
    reference_gemm_panel,
)


class TileKernelTests(CompilerSourceTestCase):
    """Tests for tile kernels with cleanup."""

    def _test_cleanup(self, src_name, func_name, tile_m, tile_n, k_values):
        """Test K-cleanup tile kernel (signature matches micro-kernel)."""
        argtypes = [
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
        ]
        func = self.compile_and_load(
            f"L3/2_tile_kernel/{src_name}", func_name, argtypes
        )

        for K in k_values:
            with self.subTest(func=func_name, K=K):
                _, a_panel = panel_a(tile_m, K, tile_m, seed=K)
                _, b_panel = panel_b(tile_n, K, tile_n, seed=K + 1000)
                c_out = np.zeros(tile_m * tile_n, dtype=np.float32)

                a_ptr = a_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                b_ptr = b_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                c_ptr = c_out.ctypes.data_as(ctypes.POINTER(ctypes.c_float))

                func(K, a_ptr, b_ptr, c_ptr)

                expected = reference_gemm_panel(
                    tile_m, tile_n, K, a_panel, b_panel
                ).reshape(-1)
                assert_allclose(c_out, expected, msg=f"{func_name} K={K}")

    def _test_full_cleanup(self, src_name, func_name, tile_m, tile_n, cases):
        """Test tile kernel with M/N partial-tile cleanup."""
        argtypes = [
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
            ctypes.c_int,
        ]
        func = self.compile_and_load(
            f"L3/2_tile_kernel/{src_name}", func_name, argtypes
        )

        for M, N, K in cases:
            with self.subTest(func=func_name, M=M, N=N, K=K):
                # The C code still reads a full tile_m x K panel and
                # tile_n x K panel, but only the first M/N rows/cols matter.
                A_full = generate_random_matrix(tile_m, K, seed=K)
                B_full = generate_random_matrix(K, tile_n, seed=K + 1000)

                a_panel = np.ascontiguousarray(A_full.T).reshape(-1)
                b_panel = np.ascontiguousarray(B_full[:, :tile_n]).reshape(-1)

                ldc = tile_n + 4
                C = np.zeros((tile_m, ldc), dtype=np.float32)
                a_ptr = a_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                b_ptr = b_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                c_ptr = C.ctypes.data_as(ctypes.POINTER(ctypes.c_float))

                func(M, N, K, a_ptr, b_ptr, c_ptr, ldc)

                expected = A_full[:M, :K] @ B_full[:K, :N]
                assert_allclose(C[:M, :N], expected, msg=f"{func_name} M={M} N={N} K={K}")

    def test_sgemm_tile_4x4_varK_cleanup(self):
        self._test_cleanup(
            "sgemm_tile_4x4_varK_cleanup.c",
            "sgemm_tile_4x4_varK_cleanup",
            4,
            4,
            [3, 7, 10],
        )

    def test_sgemm_tile_8x8_varK_cleanup(self):
        self._test_cleanup(
            "sgemm_tile_8x8_varK_cleanup.c",
            "sgemm_tile_8x8_varK_cleanup",
            8,
            8,
            [3, 7, 10, 11],
        )

    def test_sgemm_tile_6x16_varK_cleanup(self):
        self._test_cleanup(
            "sgemm_tile_6x16_varK_cleanup.c",
            "sgemm_tile_6x16_varK_cleanup",
            6,
            16,
            [3, 7, 10],
        )

    def test_sgemm_tile_8x8_varK_full_cleanup(self):
        self._test_full_cleanup(
            "sgemm_tile_8x8_varK_full_cleanup.c",
            "sgemm_tile_8x8_varK_full_cleanup",
            8,
            8,
            [
                (1, 1, 3),
                (4, 8, 7),
                (8, 4, 5),
                (8, 8, 9),
            ],
        )
