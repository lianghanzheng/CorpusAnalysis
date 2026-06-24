"""Shared utilities for compiling and testing compiler corpus C sources."""

import ctypes
import os
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np
from numpy.testing import assert_allclose as _assert_allclose

SRC_DIR = Path(__file__).resolve().parents[2] / "corpus" / "compiler" / "sources"

# Find a usable C compiler.
_CC = shutil.which("clang") or shutil.which("gcc")

# Skip all tests in this package if no compiler is available.
SKIP_REASON = "No C compiler (clang or gcc) found on PATH"
HAS_COMPILER = _CC is not None


def _shared_lib_suffix():
    return ".dylib" if sys.platform == "darwin" else ".so"


def compile_c_to_shared(src_path: Path, extra_flags=(), cache_dir: Path = None) -> Path:
    """Compile a C source file to a shared library and return its path.

    The output is cached in *cache_dir* (defaults to a fresh temp directory
    under /tmp). Reuses an existing build if the source has not changed.
    """
    if cache_dir is None:
        cache_dir = Path(tempfile.mkdtemp(prefix="compiler_corpus_test_"))
    cache_dir.mkdir(parents=True, exist_ok=True)

    suffix = _shared_lib_suffix()
    out_path = cache_dir / (src_path.stem + suffix)

    # Simple caching: skip rebuild if output exists and is newer than source.
    if out_path.exists() and out_path.stat().st_mtime >= src_path.stat().st_mtime:
        return out_path

    if sys.platform == "darwin":
        cmd = [_CC, "-dynamiclib", "-fPIC", "-O2", "-o", str(out_path), str(src_path)]
    else:
        cmd = [_CC, "-shared", "-fPIC", "-O2", "-o", str(out_path), str(src_path)]
    cmd.extend(extra_flags)

    result = shutil.which(_CC)
    if result is None:
        raise RuntimeError(f"Compiler {_CC} disappeared")

    import subprocess

    proc = subprocess.run(cmd, capture_output=True, text=True)
    if proc.returncode != 0:
        raise RuntimeError(
            f"Failed to compile {src_path}:\n{proc.stderr}\ncommand: {' '.join(cmd)}"
        )
    return out_path


def load_function(lib_path: Path, func_name: str, argtypes, restype=None):
    """Load a function from a shared library via ctypes."""
    lib = ctypes.CDLL(str(lib_path))
    func = getattr(lib, func_name)
    func.argtypes = argtypes
    func.restype = restype
    return func


def generate_random_matrix(rows: int, cols: int, seed: int = None) -> np.ndarray:
    """Return a float32 row-major random matrix."""
    rng = np.random.default_rng(seed)
    return rng.standard_normal((rows, cols), dtype=np.float32)


def assert_allclose(actual, expected, msg: str = ""):
    """Compare arrays with a tight tolerance for float32 GEMM."""
    _assert_allclose(actual, expected, rtol=1e-5, atol=1e-6, err_msg=msg)


def panel_a(M: int, K: int, tile_m: int, seed: int = None):
    """Return a full A matrix and the first tile panel in C-source layout.

    Layout: the returned panel is a 1-D array of length K * tile_m where
    panel[p * tile_m + i] == A[i, p] for i in [0, tile_m) and p in [0, K).
    """
    A = generate_random_matrix(M, K, seed=seed)
    tile = A[:tile_m, :]  # (tile_m, K)
    panel = np.ascontiguousarray(tile.T).reshape(-1)
    return A, panel


def panel_b(N: int, K: int, tile_n: int, seed: int = None):
    """Return a full B matrix and the first tile panel in C-source layout.

    Layout: the returned panel is a 1-D array of length K * tile_n where
    panel[p * tile_n + j] == B[p, j] for j in [0, tile_n) and p in [0, K).
    """
    B = generate_random_matrix(K, N, seed=seed)
    tile = B[:, :tile_n]  # (K, tile_n)
    panel = np.ascontiguousarray(tile).reshape(-1)
    return B, panel


def reference_gemm_panel(tile_m: int, tile_n: int, K: int, a_panel: np.ndarray, b_panel: np.ndarray) -> np.ndarray:
    """Reference micro-kernel result: C[tile_m, tile_n] = A[tile_m, K] @ B[K, tile_n]."""
    A = a_panel.reshape(K, tile_m).T  # (tile_m, K)
    B = b_panel.reshape(K, tile_n)    # (K, tile_n)
    return A @ B                      # (tile_m, tile_n)


# Base test class that skips the whole suite when no compiler is present.
@unittest.skipUnless(HAS_COMPILER, SKIP_REASON)
class CompilerSourceTestCase(unittest.TestCase):
    """Base class for compiler-source correctness tests."""

    _cache_dir = None

    @classmethod
    def setUpClass(cls):
        cls._cache_dir = Path(tempfile.mkdtemp(prefix="compiler_corpus_test_"))

    @classmethod
    def tearDownClass(cls):
        if cls._cache_dir and cls._cache_dir.exists():
            shutil.rmtree(cls._cache_dir, ignore_errors=True)

    def compile_and_load(self, src_name: str, func_name: str, argtypes, restype=None):
        src_path = SRC_DIR / src_name
        self.assertTrue(src_path.exists(), f"Source file not found: {src_path}")
        lib_path = compile_c_to_shared(src_path, cache_dir=self._cache_dir)
        return load_function(lib_path, func_name, argtypes, restype)
