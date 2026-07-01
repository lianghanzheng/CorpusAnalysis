# 编译器语料库构造规则

## 1. 设计动机

编译器生成汇编语料库（`corpus/compiler/`）与专家手写汇编语料库（`corpus/expert/`）
共同服务于一个研究问题：**人类对 GEMM 领域知识的注入密度如何影响编译器输出质量？**

为此，语料库沿两个维度组织：

- **干预等级（L0–L3）**：源代码中人类注入的 GEMM 领域信息密度，从零（教材实现）
  到重度（函数签名、tile shape、对齐提示均暴露给编译器）
- **功能层级（micro→tile→full→pack→scale）**：代码在完整 GEMM 实现中的角色，
  从最内层计算核心到输出后处理

这种交叉组织使得我们可以控制信息密度，观察编译器在不同密度下的行为变化。

## 2. 设计原则

**代表性而非穷举。** 覆盖专家代码中结构不同的模式，不对 tile shape、
K 长度、优化提示做笛卡尔积式扩展。每种结构模式保留 1–2 个代表性实例。

**来源真实。** L0–L2 优先从生产库或公开基准中提取已有代码，进行最小化改造
（提供 stub header 使其可 standalone 编译），保留原始循环结构不变。L3
为人工高密度构造，用于测试编译器极限。

**纯 C，无 intrinsics。** 所有源文件不得包含 NEON/SVE 等向量 intrinsic 或
内联汇编。允许的编译器提示仅限于暴露已有信息：`restrict`、`__builtin_assume_aligned`、
`__builtin_prefetch`、`#pragma omp simd`、局部 `__attribute__((aligned))`。

**来源透明。** 每个源文件头注释声明原始来源、干预等级、信息注入位置和功能角色。

**可复现。** 语料库结合已提交的源文件、构建脚本、编译器版本记录和本文档，
确保任意 commit 可重新生成。

## 3. 干预等级

| 等级 | 信息密度 | 典型来源 | 允许的特征 |
|------|----------|----------|-----------|
| **L0** | 无 | 教材、PolyBench、生产库 fallback | 朴素三重循环，无 restrict/tiling/pragma |
| **L1** | 低 | Netlib 参考、手写分块（不拆分微核） | 缓存分块、手写 unroll、BLAS 风格签名 |
| **L2** | 中 | BLIS 参考实现 | 编译期 MR/NR、`#pragma omp simd`、独立微核函数 + packing |
| **L3** | 高 | 人工构造 | 函数签名暴露 tile shape、restrict/align/prefetch，不加 cleanup |

信息可以注入在源码文本内（函数名、变量名、`restrict`）、构建标志内
（`-DBLIS_MR_s=8`），或配置文件中。每条源文件明确记录其主要注入位置。

## 4. 变体选择策略

源文件按照专家代码中出现的**结构模式**选取，而非参数组合：

1. **是否引入了新的结构模式或新的干预等级？** 如果是，纳入。
2. **是否只是现有模式的参数微调？** 如果只是更换 tile shape 等参数但结构不变，不纳入。
3. **专家代码中是否存在对应模式？** 如果不存在，除非有明确研究理由，否则不纳入。
4. **是否只是优化级别的重复？** 不为 O0/O2/O3 创建单独的源文件——这些是构建期变体。

干预等级的区分依赖于代码本身的信息密度，而非来源标签。例如同样是 OpenBLAS
源码，其 `gemm_small_matrix_kernel_nn.c` 是朴素 fallback（L0），而显式调用
微内核的驱动则达到 L2–L3。选取时需判断文件实际所含的领域知识量，将其归入
对应等级，从而避免为每个来源创建大量变体。

## 5. 语料库目录

### L0：零干预

| 文件 | 原始来源 | 说明 |
|------|----------|------|
| `polybench_sgemm_full_naive.c` | PolyBenchC-4.2.1 `linear-algebra/blas/gemm/gemm.c` | 标准三重循环，C99 VLA 风格 |
| `openblas_sgemm_full_naive_fallback.c` | OpenBLAS `kernel/generic/gemm_small_matrix_kernel_nn.c` | 生产库列优先 fallback，无分块无 restrict |

选取理由：一个教材 baseline + 一个生产库无优化回退路径，作为 L0 对照。

### L1：轻度干预

| 文件 | 原始来源 | 说明 |
|------|----------|------|
| `netlib_sgemm_full_reference_axpy.c` | Netlib Reference BLAS（算法转 C） | axpy 风格 rank-1 update + 零值跳过 |
| `handcrafted_sgemm_full_blocked_no_pack.c` | 手写（按教科书分块 GEMM） | 仅 M/N/K cache tiling，不拷贝 A/B panel |
| `handcrafted_sgemm_full_blocked_goto.c` | 手写（按 Goto/BLIS 算法） | 分块 + packing，但无独立微核函数 |

选取理由：覆盖从"仅分块"到"分块+packing"的渐进式信息注入。

### L2：中度干预

| 文件 | 原始来源 | 说明 |
|------|----------|------|
| `blis_sgemm_full_ref.c` | BLIS `ref_kernels/3/bli_gemm_ref.c` | 包含独立 `micro_8x12` + `packm_cxk` + `#pragma omp simd` |
| `blis_sgemm_micro_8x12_simd_ref.c` | BLIS `ref_kernels/1m/bli_gemm_ref.c` 后半段 | 8×12 微核，simd pragma，K 循环展开 |
| `blis_sgemm_packm_cxk_ref.c` | BLIS 参考 packing | 编译期 MR/NR，simd pragma |

选取理由：BLIS 参考实现是 L2 的典范——MR/NR 由构建宏注入、`#pragma omp simd`
暴露向量化意图、packing 与微核显式分离，但内核本身仍是纯 C。

### L3：重度干预

| 文件 | 原始来源 | 说明 |
|------|----------|------|
| `handcrafted_sgemm_micro_8x8_varK.c` | 手写 | 函数名暴露 tile shape |
| `handcrafted_sgemm_micro_6x16_varK.c` | 手写 | 同上 |
| `handcrafted_sgemm_tile_8x8_varK_cleanup.c` | 手写 | 含 K/M/N cleanup |
| `handcrafted_sgemm_full_blocked_8x8.c` | 手写 | restrict + aligned + prefetch 三级提示 |
| `handcrafted_sgemm_full_blocked_6x16.c` | 手写 | 同上，不同 tile shape |
| … | | |

选取理由：高密度人工编码，测试编译器在"所有信息均已暴露"时的极限。
当前 L3 包含 `1_micro_kernel/` 到 `5_scaling/` 的完整层级。

## 6. 目录布局

```
corpus/compiler/sources/
├── L0/  {1_micro_kernel, 2_tile_kernel, 3_full_kernel, 4_packing, 5_scaling}/
├── L1/  ...
├── L2/  ...
└── L3/  ...
```

- 第一级按干预等级分（L0–L3），第二级按功能层级分（`1_micro_kernel/` 到 `5_scaling/`）
- 功能层级编号（`1_`–`5_`）是强制的，使生成的 `.dis.s` 文件按角色排序
- 文件名格式：`<source>_<function-description>.c`，如 `polybench_sgemm_full_naive.c`

## 7. 编译器配置

语料库通过 `scripts/extract-compiler/extract-apple-clang.py` 和
`scripts/extract-compiler/extract-llvm-clang.py` 构建。每个源文件在多个优化变体下编译后反汇编：

| 变体 | LLVM Clang 标志 | Apple Clang 标志 | 说明 |
|------|----------------|-----------------|------|
| `O0` | `-O0` | `-O0` | 零优化 |
| `O2` | `-O2` | `-O2` | 标准优化 |
| `O3` | `-O3` | `-O3` | 激进优化 |
| `O3_novec` | `-O3 -fno-vectorize` | 不支持（无此问题） | 禁用自动向量化，仅 LLVM。用于对比编译器是否尊重手工分块结构 |
| `O3_aggressive` | `-O3 -ffast-math` + LLVM 调整参数 | `-O3 -ffast-math -funroll-loops` + LLVM 调整参数 | 极限优化 |

所有变体共用：`-target aarch64-linux-gnu -march=armv8-a+simd -c`。

> **关于 `O3_novec`**：benchmark 显示 LLVM 22 的 loop vectorizer 对已手动分块的 L3 源码
> （如 `sgemm_full_blocked_8x8.c`）产生反向效果——试图对已分块的内核重新向量化导致
> 寄存器压力过大和大量 spill，性能从 ~100 GFLOPS 跌至 ~15 GFLOPS（见
> `benchmarks/sgemm/L3/README.md`）。加入 `-fno-vectorize` 后性能恢复至与 Apple Clang
> 持平。该变体在语料库语言学研究中用于捕捉"编译器尊重程序员已编码的结构知识"与
> "编译器试图自行重新发现结构"两种行为模式之间的差异。

编译器版本和目标三元组记录在 `COMPILER_VERSIONS.md` 中。

## 8. 源文件头注释

每个 `.c` 文件以注释块开头，声明其来源与属性：

```c
// 层级: 3_full_kernel
// 来源: PolyBenchC-4.2.1 linear-algebra/blas/gemm/gemm.c
// 干预等级: L0
// 信息注入位置: 无（零干预）
// 角色: 完整 SGEMM，朴素三重循环
// 专家对应: 教材/基准测试中的 baseline GEMM
// 布局: A[M][K] 行优先，B[K][N] 行优先，C[M][N] 行优先
// 说明: 标准 C，无 intrinsics，无 restrict，无 tiling
```

## 9. 性能评测

`benchmarks/sgemm/` 包含 L0–L3 的单核性能天梯测试。一键复现：

```bash
cd benchmarks/sgemm
python3 run_ladder.py -o ladder.csv
python3 plot_ladder.py ladder.csv
python3 plot_scaling.py ladder.csv
```

详见 `benchmarks/sgemm/README.md`。
