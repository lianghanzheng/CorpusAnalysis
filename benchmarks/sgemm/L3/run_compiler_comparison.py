#!/usr/bin/env python3
"""Run the single-core SGEMM benchmark with Apple Clang and LLVM22 clang.

For each compiler the script performs exactly one clean build (`make all`) and
runs the three resulting binaries (OpenBLAS, BLIS, ACL).  Each binary now
outputs CSV directly; this script appends the compiler label and merges
everything into a single CSV.

Usage:
    python run_compiler_comparison.py [-o results.csv]
"""

import argparse
import csv
import os
import re
import subprocess
import sys
from pathlib import Path

BENCH_DIR = Path(__file__).parent.resolve()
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
LIBS = ["openblas", "blis", "acl"]


def _expand_make_var(text, name, value):
    """Expand a $(NAME) reference in a config.mk value."""
    return re.sub(rf"\$\(\s*{name}\s*\)", value, text)


CONFIG_MK = BENCH_DIR.parent / "config.mk"


def _read_config_var(name):
    """Read a variable assignment from config.mk."""
    config = CONFIG_MK.read_text()
    m = re.search(rf"{name}\s*:=\s*(.+)", config)
    return m.group(1).strip() if m else ""


def _acl_build_path():
    """Return the absolute ACL_BUILD path with variables expanded."""
    home = str(Path.home())
    acl_root = _read_config_var("ACL_ROOT").replace("$(HOME)", home)
    acl_build = _read_config_var("ACL_BUILD").replace("$(HOME)", home)
    acl_build = _expand_make_var(acl_build, "ACL_ROOT", acl_root)
    return acl_build


def _sdkroot():
    """Return macOS SDK root, or None if not on macOS / not needed."""
    if sys.platform != "darwin":
        return None
    try:
        return subprocess.run(
            ["xcrun", "--sdk", "macosx", "--show-sdk-path"],
            capture_output=True,
            text=True,
            check=True,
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


def build_all(cc, cxx, needs_sdkroot, extra_cflags="", extra_cxxflags=""):
    """Clean and build all three benchmark binaries for one compiler."""
    build_env = dict(os.environ)
    if needs_sdkroot and SDKROOT:
        build_env["SDKROOT"] = SDKROOT

    cmd = [
        "make", "-C", str(BENCH_DIR),
        f"CC={cc}", f"CXX={cxx}",
        f"EXTRA_CFLAGS={extra_cflags}",
        f"EXTRA_CXXFLAGS={extra_cxxflags}",
        "all",
    ]

    run(["make", "-C", str(BENCH_DIR), "clean"], env=build_env)
    run(cmd, env=build_env)


def run_binary(lib):
    """Run a single benchmark binary and return its CSV text output."""
    run_env = dict(os.environ)
    if lib == "openblas":
        run_env["OPENBLAS_NUM_THREADS"] = "1"
    elif lib == "acl":
        run_env["DYLD_LIBRARY_PATH"] = _acl_build_path()

    exe = BENCH_DIR / f"bench_sgemm_{lib}"
    result = subprocess.run(
        [str(exe)],
        cwd=str(BENCH_DIR),
        env=run_env,
        capture_output=True,
        text=True,
        check=False,
    )
    if result.returncode != 0:
        print(result.stdout)
        print(result.stderr, file=sys.stderr)
        result.check_returncode()
    return result.stdout


def parse_csv(text):
    """Parse CSV emitted by bench_sgemm.c."""
    lines = text.splitlines()
    if not lines or not lines[0].startswith("implementation,"):
        return []
    return list(csv.DictReader(lines))


def main():
    parser = argparse.ArgumentParser(description="Compare SGEMM benchmark across compilers")
    parser.add_argument(
        "-o", "--output",
        type=Path,
        default=BENCH_DIR / "compiler_comparison.csv",
        help="Output CSV path",
    )
    args = parser.parse_args()

    fieldnames = ["compiler", "compiler_label", "library", "impl", "M", "N", "K", "iters", "sec", "gflops", "status"]
    with open(args.output, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()

        for comp_key, comp_info in COMPILERS.items():
            print(f"\n=== Building with {comp_info['display']} ===", flush=True)
            needs_sdkroot = comp_key != "apple_clang"

            try:
                build_all(
                    comp_info["cc"],
                    comp_info["cxx"],
                    needs_sdkroot,
                    comp_info.get("extra_cflags", ""),
                    comp_info.get("extra_cxxflags", ""),
                )
            except subprocess.CalledProcessError as e:
                print(f"FAILED: {comp_key}/build: {e}", file=sys.stderr, flush=True)
                continue

            for lib in LIBS:
                print(f"\n-- Library: {lib} --", flush=True)
                try:
                    text = run_binary(lib)
                except subprocess.CalledProcessError as e:
                    print(f"FAILED: {comp_key}/{lib}: {e}", file=sys.stderr, flush=True)
                    continue

                rows = parse_csv(text)
                for r in rows:
                    writer.writerow({
                        "compiler": comp_key,
                        "compiler_label": comp_info["display"],
                        "library": lib,
                        "impl": r["implementation"],
                        "M": int(r["M"]),
                        "N": int(r["N"]),
                        "K": int(r["K"]),
                        "iters": int(r["iters"]),
                        "sec": float(r["sec"]),
                        "gflops": float(r["gflops"]),
                        "status": r["status"],
                    })
                print(f"Recorded {len(rows)} rows for {comp_key}/{lib}", flush=True)

    print(f"\nResults written to {args.output}")


if __name__ == "__main__":
    main()
