# Compiler Corpus

This directory contains compiler-generated AArch64 assembly for GEMM and
related kernels, used to compare against expert hand-written assembly
(OpenBLAS, KleidiAI, ARM Compute Library).

## Directory Layout

```
corpus/compiler/
├── sources/              # Hand-written C source files
│   ├── 1_micro_kernel/   # Inner compute kernels
│   ├── 2_tile_kernel/    # Fixed tiles with cleanup
│   ├── 3_full_kernel/    # Complete GEMM implementations
│   ├── 4_packing/        # Data layout transformations
│   └── 5_scaling/        # Output post-processing
├── apple-clang/          # Disassembly from Apple Clang
├── llvm-clang/           # Disassembly from LLVM Clang
├── README.md             # This file
└── COMPILER_VERSIONS.md  # Exact compiler versions and flags
```

For the full construction rules, see
`docs/compiler-corpus-construction-rules.md`.

## Quick Start

Generate the `.dis.s` files from the C sources:

```bash
# Apple Clang
python3 scripts/extract-apple-clang.py

# LLVM Clang (requires /opt/llvm22)
python3 scripts/extract-llvm-clang.py
```

Each source file is compiled at four optimization levels:

- `O0`
- `O2`
- `O3`
- `O3_aggressive`

The generated filenames preserve the source directory structure, e.g.:

```
sources/1_micro_kernel/sgemm_micro_8x8_varK.c
    -> apple-clang/1_micro_kernel_sgemm_micro_8x8_varK_O3.dis.s
```

## Corpus Version

- **Version**: 2.0
- **Refactored**: 2026-06-20
- **Git commit**: `eae78ce409e01ab2924060d8695047d1a31bb4d6`
- **Source files**: 24
- **Disassembly files**: 192 (24 sources × 4 opt levels × 2 compilers)

## Major Changes from Version 1.0

The source tree was reorganized from a boundary-based layout
(`variable_bound/`, `fixed_bound/tile_varK/`, `fixed_bound/tile_constK/`) to a
functional-layer layout (`1_micro_kernel/` through `5_scaling/`). This makes
the compiler corpus comparable to expert code at matching scales.

See `docs/compiler-corpus-construction-rules.md` for the rationale and rules.
