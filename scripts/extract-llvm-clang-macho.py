#!/opt/anaconda3/bin/python
"""
Extract C source disassembly with multiple optimization levels (Mach-O).

This script is the Mach-O counterpart to extract-llvm-clang.py: it compiles
corpus/compiler/sources with LLVM Clang targeting arm64-apple-darwin25 and
disassembles the resulting Mach-O object files with llvm-objdump.
"""

import os
import subprocess
import sys
from pathlib import Path

# Source environment file for LLVM paths
env_path = Path.home() / "envs" / "llvm22.sh"
if env_path.exists():
    result = subprocess.run(
        ["bash", "-c", f'source "{env_path}" && env'],
        capture_output=True,
        text=True,
    )
    for line in result.stdout.splitlines():
        if "=" in line:
            key, _, value = line.partition("=")
            os.environ[key] = value

OUT = Path("corpus/compiler/llvm-clang-macho")
SRC_DIR = Path("corpus/compiler/sources")
TGT = "arm64-apple-darwin25"
ARCH = "armv8-a+simd"

OUT.mkdir(parents=True, exist_ok=True)

# Remove stale .dis.s files so that source renames/deletions are reflected
for stale in OUT.glob("*.dis.s"):
    stale.unlink()

VARIANTS = [
    ("O2", ["-O2"]),
    ("O3", ["-O3"]),
    (
        "O3_novec",
        [
            "-O3",
            "-fno-vectorize",
        ],
    ),
    (
        "O3_aggressive",
        [
            "-O3",
            "-ffast-math",
            "-mllvm", "-unroll-threshold=2000",
            "-mllvm", "-aarch64-enable-ldst-opt",
            "-mllvm", "-enable-loop-distribute",
        ],
    ),
    ("O0", ["-O0"]),
]

# Collect source files (recursively); support both .c and .cpp
KERNELS = sorted(SRC_DIR.rglob("*.c")) + sorted(SRC_DIR.rglob("*.cpp"))

failed = []
tmp_o = "/tmp/c.o"
for src in KERNELS:
    rel = src.relative_to(SRC_DIR)
    K = str(rel).replace("/", "_").removesuffix(".c").removesuffix(".cpp")

    # Use clang++ for C++ sources to ensure proper name mangling and STL handling.
    compiler = "clang++" if src.suffix == ".cpp" else "clang"

    for suffix, extra_flags in VARIANTS:
        out_s = OUT / f"{K}_{suffix}.dis.s"

        # Compile
        compile_cmd = [
            compiler,
            "-target", TGT,
            "-march=" + ARCH,
            *extra_flags,
            "-c", str(src),
            "-o", tmp_o,
        ]
        if subprocess.run(compile_cmd).returncode != 0:
            print(f"FAIL compile {K} {suffix}", file=sys.stderr)
            failed.append(f"{K}_{suffix}")
            continue

        # Disassemble
        dump_cmd = [
            "llvm-objdump",
            "-d",
            tmp_o,
        ]
        with open(out_s, "w") as f:
            if subprocess.run(dump_cmd, stdout=f).returncode != 0:
                print(f"FAIL objdump {K} {suffix}", file=sys.stderr)
                failed.append(f"{K}_{suffix}")
                continue

    print(f"OK {K}")

# Cleanup temp object
Path(tmp_o).unlink(missing_ok=True)

print(
    f"\nDone: {len(KERNELS)} sources, "
    f"{len(KERNELS) * len(VARIANTS) - len(failed)} .dis.s files, "
    f"{len(failed)} failures."
)

if failed:
    sys.exit(1)
