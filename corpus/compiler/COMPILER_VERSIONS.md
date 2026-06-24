# Compiler Versions and Flags

This file records the exact compiler versions, target triples, and flags used
to build the compiler corpus.

## Apple Clang

```
Apple clang version 17.0.0 (clang-1700.4.4.1)
Target: arm64-apple-darwin25.5.0
Thread model: posix
```

Disassembly tool:

```
xcrun llvm-objdump -d
Apple LLVM version 17.0.0
```

Common compile flags:

```
-target aarch64-linux-gnu
-march=armv8-a+simd
-c
```

## LLVM Clang

```
clang version 22.1.0
Target: arm64-apple-darwin25.5.0
Thread model: posix
InstalledDir: /opt/llvm22/bin
```

Disassembly tool:

```
/opt/llvm22/bin/llvm-objdump -d
LLVM version 22.1.0
```

Common compile flags:

```
-target aarch64-linux-gnu
-march=armv8-a+simd
-c
```

Environment setup (used by `scripts/extract-llvm-clang.py`):

```bash
source ~/envs/llvm22.sh
```

Which sets:

```
PATH=/opt/llvm22/bin:$PATH
LD_LIBRARY_PATH=/opt/llvm22/lib:$LD_LIBRARY_PATH
export SDKROOT=$(xcrun --show-sdk-path)
```

## Optimization Variants

### O0

```
-O0
```

### O2

```
-O2
```

### O3

```
-O3
```

### O3_aggressive

Apple Clang:

```
-O3
-ffast-math
-funroll-loops
-mllvm -unroll-threshold=2000
```

LLVM Clang:

```
-O3
-mllvm -unroll-threshold=2000
-mllvm -aarch64-enable-ldst-opt
-mllvm -enable-loop-distribute
```

## Target

All files are compiled for:

```
Target triple: aarch64-linux-gnu
Architecture:  armv8-a+simd
```
