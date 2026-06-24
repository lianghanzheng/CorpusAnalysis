"""Numerical correctness tests for 5_scaling/ sources."""

import ctypes

import numpy as np

from tests.test_compiler_sources.utils import (
    CompilerSourceTestCase,
    assert_allclose,
    generate_random_matrix,
)


class ScalingTests(CompilerSourceTestCase):
    """Tests for output post-processing functions."""

    def test_sgemm_beta(self):
        argtypes = [
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_float,
            ctypes.POINTER(ctypes.c_float),
            ctypes.c_int,
        ]
        func = self.compile_and_load(
            "L3/5_scaling/sgemm_beta.c", "sgemm_beta", argtypes
        )

        for M, N, ldc in [(3, 5, 7), (5, 8, 10), (1, 1, 1)]:
            for beta in [0.0, 0.5, 1.0, 2.0]:
                with self.subTest(M=M, N=N, ldc=ldc, beta=beta):
                    C = generate_random_matrix(M, ldc, seed=M + N)
                    expected = C.copy()
                    expected[:, :N] *= beta

                    func(
                        M,
                        N,
                        beta,
                        C.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                        ldc,
                    )

                    assert_allclose(
                        C, expected,
                        msg=f"sgemm_beta M={M} N={N} ldc={ldc} beta={beta}",
                    )
