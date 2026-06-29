#!/opt/anaconda3/bin/python
"""
Extract BLIS sgemm kernel disassembly.

BLIS's armv8a/armsve sources contain both single- and double-precision gemm
kernels in the same .c file (as inline assembly). We compile the source files
that expose sgemm entry points and disassemble the resulting object files.

Note: the checked-in BLIS tree at ~/GitRepo/blis is configured for arm64-apple-
darwin (Mach-O), so we compile with -arch arm64 and disassemble with xcrun
llvm-objdump. This yields arm64 instructions comparable to the existing
aarch64-linux-gnu expert corpus while working on the host toolchain.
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

BLIS = Path.home() / "GitRepo" / "blis"
OUT = Path(os.environ.get("OUT", "corpus/expert"))

# Each entry maps (output basename) -> (source .c path, architecture flag).
KERNELS = [
    (
        "blis_sgemm_armv8a_asm_8x12",
        BLIS / "kernels" / "armv8a" / "3" / "bli_gemm_armv8a_asm_d6x8.c",
        "armv8-a+simd",
    ),
    (
        "blis_sgemm_armv8a_asm_12x8r",
        BLIS / "kernels" / "armv8a" / "3" / "bli_gemm_armv8a_asm_d8x6r.c",
        "armv8-a+simd",
    ),
    (
        "blis_sgemm_armsve_asm_2vx10_unindexed",
        BLIS / "kernels" / "armsve" / "3" / "bli_gemm_armsve_asm_s2vx10_unindexed.c",
        "armv8-a+sve",
    ),
]

OUT.mkdir(parents=True, exist_ok=True)

failed = []
tmp_o = "/tmp/blis_sgemm.o"

for K, src, arch in KERNELS:
    out_s = OUT / f"{K}.dis.s"

    # Compile
    compile_cmd = [
        "clang",
        "-arch", "arm64",
        "-march=" + arch,
        "-I", str(BLIS / "include" / "arm64"),
        "-I", str(BLIS / "frame" / "include"),
        "-c", str(src),
        "-o", tmp_o,
    ]
    if subprocess.run(compile_cmd, stderr=subprocess.DEVNULL).returncode != 0:
        print(f"FAIL compile {K}", file=sys.stderr)
        failed.append(K)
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
            print(f"FAIL objdump {K}", file=sys.stderr)
            failed.append(K)
            continue

    print(f"OK {K}")

# Cleanup temp object
Path(tmp_o).unlink(missing_ok=True)

if failed:
    sys.exit(1)
