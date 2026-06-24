#!/usr/bin/env python3
"""Helper to extract OpenBLAS generic reference kernels for the compiler corpus.

Usage:
    python scripts/extract-openblas-generic.py \
        --src ~/GitRepo/OpenBLAS/kernel/generic/gemm_ncopy_8.c \
        --dst corpus/compiler/sources/L1/4_packing/openblas_sgemm_ncopy_8.c \
        --cname sgemm_ncopy_8

The script keeps the original copyright header and loop body intact, and only
replaces the OpenBLAS build-system include with our minimal stub.
"""

import argparse
import re
from pathlib import Path

HEADER_TEMPLATE = """// 层级: {layer}
// 来源: OpenBLAS kernel/generic/{src_name}
// 干预等级: L1
// 信息注入位置: 源码内（手写分块与 cleanup）
// 角色: {role}
// 专家对应: OpenBLAS {cname}
// 布局: {layout}
// 说明: 纯 C，无 intrinsics

"""


def extract(src: Path, dst: Path, cname: str, layer: str, role: str, layout: str):
    text = src.read_text()

    # Keep the original file header (copyright / license) which ends at the
    # first blank line followed by an #include or function definition.
    header_match = re.search(r"^(\s*/\*.*?\*/)\s*\n", text, re.MULTILINE | re.DOTALL)
    if not header_match:
        raise RuntimeError(f"Could not locate original header block in {src}")

    original_header = header_match.group(1)
    body = text[header_match.end():]

    # Remove OpenBLAS build-system includes and stdio.
    body = re.sub(r"^#include\s+[<\"]stdio\.h[>\"]\s*\n", "", body, flags=re.MULTILINE)
    body = re.sub(r"^#include\s+\"common\.h\"\s*\n", "", body, flags=re.MULTILINE)
    body = re.sub(r"^#include\s+\"conversion_macros\.h\"\s*\n", "", body, flags=re.MULTILINE)

    # Determine relative stub include path. The stub lives at L1/openblas_minimal.h,
    # L2/blis_minimal.h, etc., i.e. directly under the intervention-level directory.
    # Files are always one or more levels below that.
    parts = dst.parent.relative_to(Path("corpus/compiler/sources")).parts
    up_count = max(0, len(parts) - 1)
    stub_include = "/".join([".."] * up_count) + "/openblas_minimal.h"
    if stub_include.startswith("/"):
        stub_include = stub_include[1:]

    corpus_header = HEADER_TEMPLATE.format(
        layer=layer,
        src_name=src.name,
        cname=cname,
        role=role,
        layout=layout,
    )

    cname_define = f'#define CNAME {cname}\n\n'
    output = original_header + "\n" + corpus_header + '#include "' + stub_include + '"\n\n' + cname_define + body

    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(output)
    print(f"Wrote {dst}")


def main():
    parser = argparse.ArgumentParser(description="Extract OpenBLAS generic kernels")
    parser.add_argument("--src", required=True, type=Path, help="OpenBLAS source file")
    parser.add_argument("--dst", required=True, type=Path, help="Destination path")
    parser.add_argument("--cname", required=True, help="Function name to define CNAME as")
    parser.add_argument("--layer", required=True, help="Functional layer (e.g. 1_micro_kernel)")
    parser.add_argument("--role", required=True, help="Short role description")
    parser.add_argument("--layout", required=True, help="Layout description")
    args = parser.parse_args()

    extract(args.src, args.dst, args.cname, args.layer, args.role, args.layout)


if __name__ == "__main__":
    main()
