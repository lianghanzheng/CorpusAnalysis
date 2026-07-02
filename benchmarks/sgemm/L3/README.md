# 单核 SGEMM 性能基准测试

本目录用于将 `../../corpus/compiler/sources/3_full_kernel/` 中的手写 C GEMM
实现与三个专家级 BLAS 库进行单核性能对比：

- OpenBLAS
- BLIS
- ARM Compute Library（ACL）

## 前置依赖

需要在本地构建并安装上述三个库。在 macOS Apple Silicon 上还需安装 Xcode
Command Line Tools 以获取系统头文件。

- OpenBLAS：`https://github.com/OpenMathLib/OpenBLAS`
- BLIS：使用 `./configure --enable-cblas --enable-threading=single <arch>` 配置
- ACL：使用 `-DACL_MULTI_ISA=OFF -DACL_ARCH_ISA=armv8-a
  -DARM_COMPUTE_ENABLE_OPENMP=OFF` 配置

## 配置

复制示例配置文件并按目标平台修改路径与目标 CPU：

```bash
cp config.mk.example config.mk
# 编辑 config.mk
```

主要变量：

- `CC` / `CXX`：编译器（Apple Clang、上游 Clang、GCC 等）
- `MCPU`：`-mcpu=` 取值，例如 `apple-m4`、`neoverse-v1`、`neoverse-n2`
- `OPT`：优化级别，默认 `-O3`；可被 `run_ladder.py` 覆盖为 `-O0` / `-O2`
- `FAST_MATH`：`-ffast-math` 开关，默认启用；可被覆盖为空字符串
- `OPENBLAS_ROOT`、`BLIS_ROOT`、`ACL_ROOT`：三个库的源码/安装根目录
- `BLIS_ARCH`：BLIS 目标架构子目录，例如 `arm64` 或 `armsve`
- `ACL_BUILD` / `ACL_ISA`：ACL 构建目录与库文件名中的 ISA 后缀
- `EXTRA_CFLAGS` / `EXTRA_CXXFLAGS`：额外编译选项，可在命令行临时覆盖，例如
  `make EXTRA_CFLAGS="-fno-vectorize"`

## 构建与运行

```bash
# 构建三个基准测试可执行文件
make all

# 分别运行
make run-openblas
make run-blis
make run-acl
```

运行结果会以 CSV 格式直接输出到 stdout，可直接重定向到文件：

```bash
make run-openblas > results_openblas.txt
make run-blis     > results_blis.txt
make run-acl      > results_acl.txt
```

CSV 列名为：`implementation,M,N,K,iters,sec,gflops,status`。验证失败的行会输出到 stderr，不会进入 CSV。

## 结果汇总

```bash
python3 summarize.py
```

该脚本会打印对比表格，并保存 `sgemm_perf_comparison.png`。

## 编译器对比实验

本目录下的 `run_compiler_comparison.py` 对比不同编译器（Apple Clang、LLVM 22）
编译出的 SGEMM 核性能。脚本对每个编译器配置只执行一次
`make clean && make all`，然后依次运行三个二进制，因此总共编译三轮：

```bash
# 运行完整实验，生成 compiler_comparison.csv
python3 run_compiler_comparison.py -o compiler_comparison.csv

# 绘制对比图，生成 compiler_comparison.png
python3 plot_compiler_comparison.py compiler_comparison.csv -o compiler_comparison.png
```

在 macOS 上，脚本会自动为非 Apple 编译器设置 `SDKROOT`，使上游 Clang 能够找到系统头文件。

### 已知现象：LLVM 22 的 loop vectorizer

在 Apple M4 上，LLVM 22 默认开启的 loop vectorizer 会把当前手写 C 微核
（`sgemm_full_blocked_8x8.c` / `sgemm_full_blocked_6x16.c`）向量化成寄存器压力
极大的代码，导致大量 spill 到栈上，性能从约 100 GFLOPS 跌至约 15 GFLOPS。
这并非实验脚本配置错误，而是 LLVM 22 对该代码风格的 heuristics 不佳。

作为对照，给 LLVM 22 加上 `-fno-vectorize` 后，其标量代码性能与 Apple Clang
基本持平。`run_compiler_comparison.py` 已将这一组配置（`llvm22_novec`）包含在内。

### 与上层天梯实验的关系

`benchmarks/sgemm/run_ladder.py` 目前执行更完整的 15 配置扫描
（3 编译器 × 5 优化/向量化配置），覆盖 L0–L3 全部实现。本目录下的
`run_compiler_comparison.py` 保持默认 `-O3 -ffast-math` 行为，用于与
OpenBLAS / BLIS / ACL 做库级对比。

## 清理

```bash
make clean
```

该命令会删除所有可执行文件与目标文件。脚本生成的结果文件与图片不会被
`make clean` 删除；如需清理请手动删除。

## 注意事项

- 测试尺寸均为 tile 对齐（`64, 96, 128, ...`），阻塞核未实现对非对齐尺寸的 cleanup。
- OpenBLAS 通过 `OPENBLAS_NUM_THREADS=1` 限制为单线程。
- ACL 运行时会设置 `DYLD_LIBRARY_PATH` 指向 `ACL_BUILD`，以便动态加载器找到
  `libarm_compute_<ISA>.dylib`。
- 计时开始前会先与链接的 BLAS 库结果进行数值正确性校验。
