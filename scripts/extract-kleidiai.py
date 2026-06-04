#!/opt/anaconda3/bin/python
"""
Extract KleidiAI kernel disassembly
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

KLEIDIAI = Path.home() / "GitRepo" / "ComputeLibrary" / "third_party" / "kleidiai"
OUT = Path(os.environ.get("OUT", "corpus/expert"))

# Collect matching source files
KERNELS = [
    p for p in KLEIDIAI.rglob("*.S")
    if "f32" in p.name
    and "qsi8" not in p.name
    and "qsi4" not in p.name
    and "sme" not in p.name
]

OUT.mkdir(parents=True, exist_ok=True)

out_prefix = "acl_kleidiai"
failed = []

for asm in sorted(KERNELS):
    # Derive output name: path under kleidiai with / -> _, dropping .S
    rel = asm.relative_to(KLEIDIAI.parent)
    K = str(rel).replace("/", "_").removesuffix(".S")

    arch = "armv8-a+sve" if "sve" in asm.name else "armv8-a+simd"

    tmp_o = "/tmp/acl.o"
    out_s = OUT / f"{out_prefix}_{K}.dis.s"

    # Compile
    compile_cmd = [
        "clang",
        "-target", "aarch64-linux-gnu",
        "-march=" + arch,
        "-x", "assembler-with-cpp",
        "-I", str(KLEIDIAI),
        "-c", str(asm),
        "-o", tmp_o,
    ]
    if subprocess.run(compile_cmd, stderr=subprocess.DEVNULL).returncode != 0:
        print(f"FAIL compile {out_prefix}_{K}", file=sys.stderr)
        failed.append(K)
        continue

    # Disassemble
    dump_cmd = [
        "llvm-objdump",
        "-d",
        tmp_o,
    ]
    with open(out_s, "w") as f:
        if subprocess.run(dump_cmd, stdout=f).returncode != 0:
            print(f"FAIL objdump {out_prefix}_{K}", file=sys.stderr)
            failed.append(K)
            continue

    print(f"OK {out_prefix}_{K}")

# Cleanup temp object
Path(tmp_o).unlink(missing_ok=True)

if failed:
    sys.exit(1)
