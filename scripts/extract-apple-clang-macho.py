#!/opt/anaconda3/bin/python
"""
Extract C source disassembly with multiple optimization levels (Mach-O).

This script is the Mach-O counterpart to extract-apple-clang.py: it compiles
corpus/compiler/sources with Apple Clang targeting arm64-apple-darwin25 and
disassembles the resulting Mach-O object files with xcrun llvm-objdump.
"""

import os
import subprocess
import sys
from pathlib import Path

OUT = Path("corpus/compiler/apple-clang-macho")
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
        "O3_aggressive",
        [
            "-O3",
            "-ffast-math",
            "-funroll-loops",
            "-mllvm", "-unroll-threshold=2000",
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
            "xcrun",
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
