#!/usr/bin/env python3
"""
Extract C source disassembly with multiple optimization levels (GCC).

GCC uses the host's default target on this machine, so no -target is passed.
All other toolchain settings live in extract_config.yaml.
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))

from extract_shared import load_config, load_llvm_env, run_compiler_corpus

# GCC uses the host default target; kept as None so no -target flag is emitted.
TARGET = None


def main() -> None:
    load_llvm_env()
    cfg = load_config("gcc-macho")
    run_compiler_corpus(cfg, target=TARGET)


if __name__ == "__main__":
    main()
