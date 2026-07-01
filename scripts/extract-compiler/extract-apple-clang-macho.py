#!/usr/bin/env python3
"""
Extract C source disassembly with multiple optimization levels (Apple Clang, Mach-O).

Target triple is intentionally hard-coded here; all other toolchain settings
live in extract_config.yaml.
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))

from extract_shared import load_config, load_llvm_env, run_compiler_corpus

# Hard-coded target triple for this script.
TARGET = "arm64-apple-darwin25"


def main() -> None:
    load_llvm_env()
    cfg = load_config("apple-clang-macho")
    run_compiler_corpus(cfg, target=TARGET)


if __name__ == "__main__":
    main()
