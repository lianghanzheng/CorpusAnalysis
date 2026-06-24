#!/usr/bin/env python3
"""Run the full SGEMM performance ladder across L0–L3 with 3 compiler configs.

Builds each level's bench binary with each compiler, executes it, and collects
all CSV output into a single ``ladder.csv``.
"""

import argparse
import csv
import os
import re
import subprocess
import sys
from pathlib import Path

BENCH_DIR = Path(__file__).parent.resolve()

# ---------------------------------------------------------------------------
# Compiler configurations
# ---------------------------------------------------------------------------
COMPILERS = {
    "apple_clang": {
        "cc": "clang",
        "cxx": "clang++",
        "display": "Apple Clang",
        "extra_cflags": "",
        "extra_cxxflags": "",
    },
    "llvm22": {
        "cc": "/opt/llvm22/bin/clang",
        "cxx": "/opt/llvm22/bin/clang++",
        "display": "LLVM 22",
        "extra_cflags": "",
        "extra_cxxflags": "",
    },
    "llvm22_novec": {
        "cc": "/opt/llvm22/bin/clang",
        "cxx": "/opt/llvm22/bin/clang++",
        "display": "LLVM 22 (-fno-vectorize)",
        "extra_cflags": "-fno-vectorize",
        "extra_cxxflags": "-fno-vectorize",
    },
}

# ---------------------------------------------------------------------------
# Level definitions
# ---------------------------------------------------------------------------
LEVELS = {
    "L0": {"dir": "L0", "binary": "bench_sgemm_l0"},
    "L1": {"dir": "L1", "binary": "bench_sgemm_l1"},
    "L2": {"dir": "L2", "binary": "bench_sgemm_l2"},
    "L3": {"dir": "L3", "binary": "bench_sgemm_openblas"},
}

# L3 bench_sgemm.c measures 7 implementations; for the ladder we keep the
# two blocked kernels and the reference BLAS row.
L3_KEEP = {"our_blocked_8x8": "l3a_blocked_8x8",
           "our_blocked_6x16": "l3b_blocked_6x16",
           "library_blas":     "reference_openblas"}


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
def _sdkroot():
    if sys.platform != "darwin":
        return None
    try:
        return subprocess.run(
            ["xcrun", "--sdk", "macosx", "--show-sdk-path"],
            capture_output=True, text=True, check=True,
        ).stdout.strip()
    except (subprocess.CalledProcessError, FileNotFoundError):
        return None


SDKROOT = _sdkroot()


def run(cmd, **kwargs):
    print(f"$ {' '.join(str(c) for c in cmd)}", flush=True)
    env = kwargs.pop("env", None)
    if env is not None:
        kwargs["env"] = env
    return subprocess.run(cmd, check=True, **kwargs)


def build_level(level_dir, cc, cxx, needs_sdkroot, extra_cflags="", extra_cxxflags=""):
    build_env = dict(os.environ)
    if needs_sdkroot and SDKROOT:
        build_env["SDKROOT"] = SDKROOT

    abs_dir = BENCH_DIR / level_dir
    run(["make", "-C", str(abs_dir), "clean"], env=build_env)
    run(["make", "-C", str(abs_dir), "all",
         f"CC={cc}", f"CXX={cxx}",
         f"EXTRA_CFLAGS={extra_cflags}",
         f"EXTRA_CXXFLAGS={extra_cxxflags}"],
        env=build_env)


def run_binary(level_dir, binary_name):
    run_env = dict(os.environ)
    run_env["OPENBLAS_NUM_THREADS"] = "1"

    exe = BENCH_DIR / level_dir / binary_name
    result = subprocess.run(
        [str(exe)], cwd=str(exe.parent),
        env=run_env, capture_output=True, text=True, check=False,
    )
    if result.returncode != 0:
        print(result.stdout)
        print(result.stderr, file=sys.stderr)
        result.check_returncode()
    return result.stdout


def parse_csv(text):
    lines = text.splitlines()
    if not lines or not lines[0].startswith("implementation,"):
        return []
    return list(csv.DictReader(lines))


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
def main():
    parser = argparse.ArgumentParser(description="Run SGEMM performance ladder")
    parser.add_argument("-o", "--output", type=Path,
                        default=BENCH_DIR / "ladder.csv",
                        help="Output CSV path")
    args = parser.parse_args()

    fieldnames = ["compiler", "compiler_label", "level", "impl",
                  "M", "N", "K", "iters", "sec", "gflops", "status"]

    with open(args.output, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()

        for comp_key, comp_info in COMPILERS.items():
            print(f"\n{'='*60}")
            print(f"  Compiler: {comp_info['display']}")
            print(f"{'='*60}", flush=True)

            needs_sdkroot = comp_key != "apple_clang"

            for level_name, level_info in LEVELS.items():
                print(f"\n-- {level_name} ({level_info['dir']}) --", flush=True)

                try:
                    build_level(
                        level_info["dir"],
                        comp_info["cc"], comp_info["cxx"],
                        needs_sdkroot,
                        comp_info.get("extra_cflags", ""),
                        comp_info.get("extra_cxxflags", ""),
                    )
                except subprocess.CalledProcessError as e:
                    print(f"BUILD FAILED: {comp_key}/{level_name}: {e}",
                          file=sys.stderr, flush=True)
                    continue

                try:
                    text = run_binary(level_info["dir"], level_info["binary"])
                except subprocess.CalledProcessError as e:
                    print(f"RUN FAILED: {comp_key}/{level_name}: {e}",
                          file=sys.stderr, flush=True)
                    continue

                rows = parse_csv(text)
                for r in rows:
                    impl = r["implementation"]

                    # L3: filter down to the two ladder implementations.
                    if level_name == "L3":
                        if impl not in L3_KEEP:
                            continue
                        impl = L3_KEEP[impl]

                    writer.writerow({
                        "compiler": comp_key,
                        "compiler_label": comp_info["display"],
                        "level": level_name,
                        "impl": impl,
                        "M": int(r["M"]),
                        "N": int(r["N"]),
                        "K": int(r["K"]),
                        "iters": int(r["iters"]),
                        "sec": float(r["sec"]),
                        "gflops": float(r["gflops"]),
                        "status": r["status"],
                    })
                print(f"  -> {len(rows)} rows", flush=True)

    print(f"\nResults written to {args.output}")


if __name__ == "__main__":
    main()
