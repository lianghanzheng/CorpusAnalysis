"""Numerical correctness tests for 4_packing/ sources."""

import ctypes

import numpy as np

from tests.test_compiler_sources.utils import (
    CompilerSourceTestCase,
    assert_allclose,
    generate_random_matrix,
)


class PackingTests(CompilerSourceTestCase):
    """Tests for packing and layout transformation functions."""

    def _test_ncopy(self, src_name, func_name, width):
        argtypes = [
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
        ]
        func = self.compile_and_load(
            f"L3/4_packing/{src_name}", func_name, argtypes
        )

        for m, ld in [(3, 12), (5, 14), (10, 20)]:
            with self.subTest(func=func_name, m=m, ld=ld):
                src = generate_random_matrix(m, ld, seed=m + ld)
                dst = np.zeros(m * width, dtype=np.float32)

                func(
                    m,
                    src.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    ld,
                    dst.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                )

                expected = src[:, :width].copy().reshape(-1)
                assert_allclose(dst, expected, msg=f"{func_name} m={m} ld={ld}")

    def _test_tcopy(self, src_name, func_name, width):
        argtypes = [
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
        ]
        func = self.compile_and_load(
            f"L3/4_packing/{src_name}", func_name, argtypes
        )

        for k, ld in [(3, 20), (5, 22), (10, 30)]:
            with self.subTest(func=func_name, k=k, ld=ld):
                src = generate_random_matrix(k, ld, seed=k + ld)
                dst = np.zeros(width * k, dtype=np.float32)

                func(
                    k,
                    src.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    ld,
                    dst.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                )

                expected = src[:, :width].T.copy().reshape(-1)
                assert_allclose(dst, expected, msg=f"{func_name} k={k} ld={ld}")

    def test_sgemm_ncopy_4(self):
        self._test_ncopy("sgemm_ncopy_4.c", "sgemm_ncopy_4", 4)

    def test_sgemm_ncopy_8(self):
        self._test_ncopy("sgemm_ncopy_8.c", "sgemm_ncopy_8", 8)

    def test_sgemm_tcopy_8(self):
        self._test_tcopy("sgemm_tcopy_8.c", "sgemm_tcopy_8", 8)

    def test_sgemm_tcopy_16(self):
        self._test_tcopy("sgemm_tcopy_16.c", "sgemm_tcopy_16", 16)

    def test_conv2d_im2col(self):
        argtypes = [
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
            ctypes.POINTER(ctypes.c_float),
        ]
        func = self.compile_and_load(
            "L3/4_packing/conv2d_im2col.c", "conv2d_im2col", argtypes
        )

        cases = [
            (1, 5, 5, 3, 2, 3, 3, 1),
            (2, 7, 7, 4, 3, 3, 3, 2),
            (1, 4, 4, 2, 1, 1, 1, 1),
        ]
        for N, H, W, C, K, R, S, stride in cases:
            with self.subTest(N=N, H=H, W=W, C=C, K=K, R=R, S=S, stride=stride):
                input_arr = generate_random_matrix(N, H * W * C, seed=1).reshape(-1)
                weight_arr = generate_random_matrix(K, R * S * C, seed=2).reshape(-1)
                H_out = (H - R) // stride + 1
                W_out = (W - S) // stride + 1
                output_arr = np.zeros(N * H_out * W_out * K, dtype=np.float32)

                func(
                    N, H, W, C, K, R, S, stride,
                    input_arr.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    weight_arr.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                    output_arr.ctypes.data_as(ctypes.POINTER(ctypes.c_float)),
                )

                # Reference: direct nested-loop convolution.
                expected = np.zeros(N * H_out * W_out * K, dtype=np.float32)
                for n in range(N):
                    for k in range(K):
                        for y in range(H_out):
                            for x in range(W_out):
                                s = 0.0
                                for c in range(C):
                                    for r in range(R):
                                        for ss in range(S):
                                            in_idx = (
                                                n * H * W * C
                                                + (y * stride + r) * W * C
                                                + (x * stride + ss) * C
                                                + c
                                            )
                                            w_idx = k * R * S * C + r * S * C + ss * C + c
                                            s += input_arr[in_idx] * weight_arr[w_idx]
                                out_idx = n * H_out * W_out * K + y * W_out * K + x * K + k
                                expected[out_idx] = s

                assert_allclose(
                    output_arr, expected,
                    msg=f"conv2d_im2col N={N} H={H} W={W} C={C} K={K} R={R} S={S} stride={stride}",
                )
