"""Numerical correctness tests for 1_micro_kernel/ sources."""

import ctypes

import numpy as np

from tests.test_compiler_sources.utils import (
    CompilerSourceTestCase,
    assert_allclose,
    panel_a,
    panel_b,
    reference_gemm_panel,
)


class MicroKernelTests(CompilerSourceTestCase):
    """Tests for inner GEMM micro-kernels."""

    def _test_micro_kernel(self, src_name, func_name, tile_m, tile_n, k_values, const_k=None):
        """Helper to test one micro-kernel source file."""
        if const_k is not None:
            argtypes = [
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
            ]
        else:
            argtypes = [
                ctypes.c_int,
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
                ctypes.POINTER(ctypes.c_float),
            ]

        func = self.compile_and_load(
            f"L3/1_micro_kernel/{src_name}", func_name, argtypes
        )

        for K in k_values:
            with self.subTest(func=func_name, K=K):
                _, a_panel = panel_a(tile_m, K, tile_m, seed=K)
                _, b_panel = panel_b(tile_n, K, tile_n, seed=K + 1000)
                c_out = np.zeros(tile_m * tile_n, dtype=np.float32)

                a_ptr = a_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                b_ptr = b_panel.ctypes.data_as(ctypes.POINTER(ctypes.c_float))
                c_ptr = c_out.ctypes.data_as(ctypes.POINTER(ctypes.c_float))

                if const_k is not None:
                    self.assertEqual(K, const_k)
                    func(a_ptr, b_ptr, c_ptr)
                else:
                    func(K, a_ptr, b_ptr, c_ptr)

                expected = reference_gemm_panel(
                    tile_m, tile_n, K, a_panel, b_panel
                ).reshape(-1)
                assert_allclose(c_out, expected, msg=f"{func_name} K={K}")

    def test_sgemm_micro_4x4_varK(self):
        self._test_micro_kernel(
            "sgemm_micro_4x4_varK.c", "sgemm_micro_4x4_varK", 4, 4, [1, 4, 7, 8]
        )

    def test_sgemm_micro_8x8_varK(self):
        self._test_micro_kernel(
            "sgemm_micro_8x8_varK.c", "sgemm_micro_8x8_varK", 8, 8, [1, 7, 8, 15]
        )

    def test_sgemm_micro_6x16_varK(self):
        self._test_micro_kernel(
            "sgemm_micro_6x16_varK.c", "sgemm_micro_6x16_varK", 6, 16, [1, 4, 8, 11]
        )

    def test_sgemm_micro_6x8x4_varK(self):
        self._test_micro_kernel(
            "sgemm_micro_6x8x4_varK.c", "sgemm_micro_6x8x4_varK", 6, 8, [1, 4, 8]
        )

    def test_sgemm_micro_4x4_constK8(self):
        self._test_micro_kernel(
            "sgemm_micro_4x4_constK8.c",
            "sgemm_micro_4x4_constK8",
            4,
            4,
            [8],
            const_k=8,
        )

    def test_sgemm_micro_8x8_constK8(self):
        self._test_micro_kernel(
            "sgemm_micro_8x8_constK8.c",
            "sgemm_micro_8x8_constK8",
            8,
            8,
            [8],
            const_k=8,
        )

    def test_sgemm_micro_6x16_constK8(self):
        self._test_micro_kernel(
            "sgemm_micro_6x16_constK8.c",
            "sgemm_micro_6x16_constK8",
            6,
            16,
            [8],
            const_k=8,
        )

    def test_sgemm_micro_8x8_constK32(self):
        self._test_micro_kernel(
            "sgemm_micro_8x8_constK32.c",
            "sgemm_micro_8x8_constK32",
            8,
            8,
            [32],
            const_k=32,
        )
