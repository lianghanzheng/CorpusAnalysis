#!/opt/anaconda3/bin/python
"""
Extract OpenBLAS kernel disassembly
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

OUT = Path("corpus/expert")
OPENBLAS = Path.home() / "GitRepo" / "OpenBLAS"

KERNELS = [
    "sgemm_kernel_4x4",
    "sgemm_kernel_8x8",
    "sgemm_kernel_16x4",
    "sgemm_kernel_16x4_thunderx2t99",
    "sgemm_kernel_8x8_cortexa53",
    "sgemm_ncopy_4",
    "sgemm_ncopy_8",
    "sgemm_tcopy_8",
    "sgemm_tcopy_16",
    "sgemm_beta",
]

OUT.mkdir(parents=True, exist_ok=True)

failed = []
for K in KERNELS:
    asm = OPENBLAS / "kernel" / "arm64" / f"{K}.S"
    tmp_o = f"/tmp/{K}.o"
    out_s = OUT / f"openblas_{K}.dis.s"

    # Compile
    compile_cmd = [
        f"clang",
        "-target", "aarch64-linux-gnu",
        "-march=armv8-a+simd",
        "-I", str(OPENBLAS),
        "-c", str(asm),
        "-o", tmp_o,
    ]
    if subprocess.run(compile_cmd).returncode != 0:
        print(f"FAIL compile openblas_{K}", file=sys.stderr)
        failed.append(K)
        continue

    # Disassemble
    dump_cmd = [
        f"llvm-objdump",
        "-d",
        tmp_o,
    ]
    with open(out_s, "w") as f:
        if subprocess.run(dump_cmd, stdout=f).returncode != 0:
            print(f"FAIL objdump openblas_{K}", file=sys.stderr)
            failed.append(K)
            continue

    # Cleanup
    Path(tmp_o).unlink(missing_ok=True)
    print(f"OK openblas_{K}")

if failed:
    sys.exit(1)
