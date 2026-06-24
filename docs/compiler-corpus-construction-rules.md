# 编译器语料库构造规则

## 1. 目的

本文档定义 ARM AArch64 GEMM 微内核研究中，**编译器生成汇编语料库**的构造规则。该语料库通过使用 Clang/LLVM 和 Apple Clang 在多个优化级别下编译真实世界或人工构造的源文件，然后反汇编生成的目标文件得到。

本规则旨在确保：

- 编译器语料库能够与专家手写汇编（OpenBLAS、KleidiAI、ARM Compute Library、BLIS）**具有可比性**；
- 源代码集合覆盖从“零干预”到“高密度信息注入”的**连续光谱**，从而观察编译器在不同信息密度下的行为；
- 构造过程在不同机器和不同 commit 之间**可复现**；
- 所有源文件的来源、干预等级和功能角色均有明确记录。

## 2. 术语

### 2.1 干预等级（Intervention Levels）

源文件按照人类向源代码或构建系统中注入 GEMM 领域信息的密度，分为四个等级：

| 等级 | 名称 | 信息密度 | 典型来源 | 研究问题 |
|---|---|---|---|---|
| **L0** | 零干预 | 无 | 教材实现、PolyBench | C 语义本身是否足以生成微内核？ |
| **L1** | 轻度干预 | 低 | Eigen/GLAS 纯 C/C++ fallback、OpenBLAS generic | 生产级抽象与工程经验是否足够？ |
| **L2** | 中度干预 | 中 | BLIS 参考实现、Polly/Pluto/MLIR affine 输出 | 显式循环变换、调度提示、tile shape 是否足够？ |
| **L3** | 重度干预 | 高 | 人工构造的类 BLAS C/C++ 实现 | 人类以函数名、签名、布局假设注入信息后，编译器极限在哪里？ |

信息可以注入在：

- **源代码文本内**（函数名、变量名、`restrict`、`__builtin_assume_aligned`、tile shape 常量）；
- **构建系统/编译器标志内**（`-DBLIS_MR_s=8`、`-funroll-loops`、`-mllvm` 参数）；
- **外部配置文件中**（多面体调度约束、`#pragma omp simd`）。

本语料库要求**明确记录每条源文件的干预等级和主要信息注入位置**。

### 2.2 编译器语料库 vs 专家语料库

- **编译器语料库**（`corpus/compiler/sources/`）：存放将被 Clang/LLVM 编译的源文件，按功能层级组织。
- **专家语料库**（`corpus/expert/`）：存放 OpenBLAS、KleidiAI、ARM Compute Library、BLIS 等专家手写汇编，按库/架构组织。

两者通过统一的功能标签（见 §4）进行比较。

## 3. 高层原则

### 3.1 按功能层级组织

源文件按照其在完整 GEMM 实现中扮演的**角色**进行分组，而不是按照编译期已知信息的多少。层级划分如下：

| 层级 | 角色 | 专家代码对应部分 |
|---|---|---|
| `1_micro_kernel/` | 最内层计算核心 | `kernel_*` 的核心循环 |
| `2_tile_kernel/` | 固定 tile 并包含 cleanup | 核心循环 + K/M/N cleanup |
| `3_full_kernel/` | 完整 GEMM 驱动 | 完整 `kernel_*` 函数 |
| `4_packing/` | 数据布局转换 | `ncopy_*`、`tcopy_*`、im2col |
| `5_scaling/` | 输出后处理 | `beta`、clamp |

### 3.2 可接受的源代码语言

所有源文件必须满足：

- **标准 C 或 C++**；
- **不得包含 NEON/SVE/AVX 等 intrinsics**；
- **不得包含内联汇编**（专家语料库除外）；
- 不得使用改变抽象语义的编译器特定属性（例如 `__attribute__((optimize))`）。

允许使用的提示仅限于向编译器暴露信息：

- `restrict`；
- `__builtin_assume_aligned`；
- `__builtin_prefetch`；
- 局部缓冲区上的 `__attribute__((aligned(N)))`；
- `#pragma omp simd`（L2 常见）；
- C++ `template`、引用、重载等语言特性（L1 来源如 Eigen 可能使用）。

### 3.3 代表性而非穷举性

源代码集合必须覆盖专家代码中**结构不同的模式**，而不是覆盖所有可能的参数组合。避免将 tile shape、K 长度、优化提示和边界策略做笛卡尔积式扩展。

### 3.4 来源透明

每个源文件必须在头注释中说明：

- **原始来源**（例如 `PolyBenchC-4.2.1`、`BLIS 1.2`、`OpenBLAS 0.3.x`、`hand-crafted`）；
- **干预等级**（L0/L1/L2/L3）；
- **主要信息注入位置**（源码内 / 构建标志 / 配置文件）；
- **功能角色**（对应 §4 中的层级）。

### 3.5 可复现构建

每个 `.dis.s` 文件必须能够从以下要素派生：

- 已提交的源文件；
- 已提交的构建脚本；
- 文档化的编译器版本和目标三元组；
- 该文件对应的干预等级与构建标志。

## 4. 目录结构

顶层按**干预等级**分为 `L0`、`L1`、`L2`、`L3` 四个目录；每个等级目录内部再按**功能层级**组织：

```
corpus/compiler/sources/
├── L0/
│   ├── 1_micro_kernel/
│   ├── 2_tile_kernel/
│   ├── 3_full_kernel/
│   ├── 4_packing/
│   └── 5_scaling/
├── L1/
│   ├── 1_micro_kernel/
│   ├── 2_tile_kernel/
│   ├── 3_full_kernel/
│   ├── 4_packing/
│   └── 5_scaling/
├── L2/
│   ├── 1_micro_kernel/
│   ├── 2_tile_kernel/
│   ├── 3_full_kernel/
│   ├── 4_packing/
│   └── 5_scaling/
└── L3/
    ├── 1_micro_kernel/
    ├── 2_tile_kernel/
    ├── 3_full_kernel/
    ├── 4_packing/
    └── 5_scaling/
```

- 干预等级目录（`L0/`、`L1/`、`L2/`、`L3/`）用于区分人类注入信息的密度；
- 功能层级目录（`1_micro_kernel/`、`2_tile_kernel/`、……）用于区分代码在 GEMM 实现中的角色；
- 功能层级编号（`1_`、`2_`、……）是强制的，这样生成的 `.dis.s` 文件名会按角色排序，脚本也能从文件名中识别层级。

当前已有的手写高密度实现统一存放在 `L3/` 下。

## 5. 源文件来源与干预等级

### 5.1 L0：零干预

**定义**：自然出现的、未经过 GEMM 特定优化的朴素实现。允许将生产库中实际为朴素实现、仅保留库函数签名的 fallback 单独标记为 **L0-fallback**，以便与零干预教材实现并列对照。

**规则**：

- 标准三重循环或教材式实现；
- 不使用 `restrict`、tiling、packing、向量化提示；
- 可以来自 PolyBench、教科书代码、简单基准测试，或生产库中未加优化的 fallback；
- `L0-fallback` 必须在头注释中明确标注，且不得包含缓存分块、手写 unroll 等 L1 特征。

**代表性文件**：

- `polybench_sgemm_full_naive.c`（改编自 PolyBenchC-4.2.1 `linear-algebra/blas/gemm/gemm.c`）；
- `openblas_sgemm_full_naive_fallback.c`（OpenBLAS `kernel/generic/gemm_small_matrix_kernel_nn.c`，原误标为 L1，实为朴素列优先实现）。

### 5.2 L1：轻度干预

**定义**：生产库中未使用 intrinsics 的通用 fallback，或经过工程调优但仍保持通用性的纯 C/C++ 实现。

**规则**：

- 可包含缓存分块、手写 unroll、简单的向量化提示（如 `#pragma omp simd`）；
- 函数签名不强制暴露 tile shape；
- 不假设输入维度为 tile 的整数倍。

**代表性文件**：

- `netlib_sgemm_full_reference_axpy.c`（Netlib Reference BLAS 算法，axpy 风格 rank-1 update + 零值跳跃，转换为行优先 C）；
- `handcrafted_sgemm_full_blocked_no_pack.c`（仅做 cache tiling，不拷贝 A/B panel，介于 naive 与 Goto 之间）；
- `handcrafted_sgemm_full_blocked_goto.c`（遵循 Goto/BLIS 分块 + packing 的纯 C 实现，无 intrinsics）。

### 5.3 L2：中度干预

**定义**：显式包含调度信息、多面体优化输出、或 BLIS 参考实现的版本。信息密度高于 L1，但源代码仍保持一定程度的通用性。

**规则**：

- 可通过构建宏注入 MR/NR（例如 `-DBLIS_MR_s=8`）；
- 可使用 `#pragma omp simd` 或 `#pragma scop`；
- 函数签名可能仍接受运行时维度，但内部循环边界为编译期常量。

**代表性文件**：

- `blis_gemm_simd_ref.c`（BLIS `ref_kernels/3/bli_gemm_ref.c` 后半段，编译期 MR/NR + `#pragma omp simd`）；
- `blis_packm_cxk_ref.c`（BLIS 参考 packing，使用 simd pragma）；
- 经 Polly/Pluto/MLIR affine 变换后的 PolyBench 输出。

### 5.4 L3：重度干预

**定义**：人类以高密度信息直接编码微内核结构，函数名、签名、布局假设均服务于编译器优化。

**规则**：

- 函数签名必须在名称中体现 tile shape、K 策略或算法；
- 可显式使用 `restrict`、`__builtin_assume_aligned`、`__builtin_prefetch`；
- 源代码本身即是“如何生成微内核”的强提示。

**代表性文件**：

- `sgemm_micro_8x8_varK.c`
- `sgemm_tile_8x8_varK_cleanup.c`
- `sgemm_full_blocked_8x8_prefetch.c`

## 6. 功能层级定义与规则

### 6.1 `1_micro_kernel/`

**定义**：计算固定大小 C tile 的函数，**没有 M 或 N 方向的外层循环**，理想情况下 K 循环完全展开或只有一个单一循环。

**规则**：

- 函数签名必须在名称中体现 tile shape：`sgemm_micro_<M>x<N>[_constK<K>|_varK]`；
- M 和 N 是函数名中编码的编译期常量；
- K 的处理方式只能是以下两种之一：
  - 编译期常量（`_constK<K>`）；
  - 运行时参数（`_varK`），并只有一个 K 循环。
- 不得有 M/N 边界检查；
- 本层**不要求**包含 K cleanup；如果包含，请将文件移动到 `2_tile_kernel/`。

**代表性 tile shape**（从专家代码中选取）：

- `2x2`  – OpenBLAS generic fallback / BLIS 参考；
- `4x4`  – OpenBLAS 小核心微内核；
- `8x8`  – OpenBLAS ARM64 NEON 微内核；
- `6x16` – KleidiAI 主流微内核；
- `6x8x4`– KleidiAI 张量 tile 风格；
- `8x12` – BLIS ARMv8a 参考配置。

**K 长度策略**：

- `_varK`：保持循环通用；
- `_constK`：使用 2 的幂或专家展开中常见的 K 值（8、16、32、64）。不要为每个 K 值都创建文件。

### 6.2 `2_tile_kernel/`

**定义**：固定 M×N tile 的核函数，K 在运行时可变，并且函数包含 **K cleanup** 和/或 **部分 M/N tile 处理**。

**规则**：

- 函数名：`sgemm_tile_<M>x<N>_varK[_cleanup|_full_cleanup]`；
- 必须至少包含一条 cleanup 路径（K % unroll_factor、M % M_tile 或 N % N_tile）；
- 不得包含 M/N tiling 的外层循环（那属于 `3_full_kernel/`）。

### 6.3 `3_full_kernel/`

**定义**：完整的 `sgemm(M,N,K,A,B,C)` 实现，M、N、K 均为运行时参数。

**规则**：

- 函数名：`sgemm_full_<algorithm>[_<hint>]`；
- 必须接受 M、N、K 作为参数；
- 算法变体必须在结构上有显著区别：
  - `naive`：三层嵌套循环；
  - `tiled`：在 M/N/K 上做显式分块，但不调用微内核函数；
  - `blocked_<M>x<N>`：外层 M/N 循环调用静态 `micro_<M>x<N>` 函数。
- 提示信息作为后缀编码，且仅限于暴露信息给编译器的提示：
  - `_restrict`：指针使用 `restrict`；
  - `_aligned`：使用 `__builtin_assume_aligned`；
  - `_prefetch`：使用 `__builtin_prefetch`。

**限制**：full-kernel 变体数量应保持较少。通常一个 baseline、一个 tiled、两个 blocked 变体（不同 tile shape）即可。

### 6.4 `4_packing/`

**定义**：将 A/B 矩阵复制或转换成适合微内核处理的布局的函数。

**规则**：

- 函数名：`sgemm_<op>_<width>` 或 `conv2d_im2col`；
- 必须是内存带宽受限，几乎不包含浮点计算；
- 宽度应与 `1_micro_kernel/` 中使用的微内核 tile 宽度匹配。

**代表性函数**：

- `sgemm_ncopy_4`、`sgemm_ncopy_8`；
- `sgemm_tcopy_8`、`sgemm_tcopy_16`；
- `sgemm_packm_cxk`（BLIS 风格 packing）；
- `conv2d_im2col`（作为非 GEMM 的 packing 类比）。

### 6.5 `5_scaling/`

**定义**：输出后处理，例如 C = beta * C 或 clamping。

**规则**：

- 函数名：`sgemm_<op>`；
- 必须简单且规则。

**代表性函数**：

- `sgemm_beta`；
- `sgemm_scalv`（BLIS 风格）；
- `sgemm_clamp`（可选）。

## 7. 文件命名规范

每个源文件名必须能从其层级、功能、来源和干预等级派生：

```
<layer>_<source>_<function-description>.<ext>
```

其中：

- `<layer>` 为层级目录名（如 `1_micro_kernel`）；
- `<source>` 为来源标识（`polybench`、`blis`、`openblas`、`eigen`、`handcrafted`）；
- `<function-description>` 描述函数功能；
- `<ext>` 为 `c` 或 `cpp`。

示例：

```
1_micro_kernel/blis_sgemm_micro_2x2_ref.c
1_micro_kernel/openblas_sgemm_micro_2x2.c
1_micro_kernel/handcrafted_sgemm_micro_8x8_varK.c
2_tile_kernel/blis_sgemm_tile_8x12_varK_cleanup.c
3_full_kernel/handcrafted_sgemm_full_blocked_8x8_prefetch.c
4_packing/blis_sgemm_packm_cxk_ref.c
5_scaling/blis_sgemm_scalv_ref.c
```

构建脚本通过将 `/` 替换为 `_` 并在末尾追加优化级别后缀，生成对应的 `.dis.s` 文件名。

## 8. 代码风格与约束

### 8.1 数据类型

- 除非单独研究双精度，否则所有操作数使用 `float`；
- 循环索引和大小使用 `int` 或库定义的 `dim_t`/`BLASLONG`（真实世界来源允许保留原类型）。

### 8.2 循环结构

- 在 `1_micro_kernel/` 中，使用标量临时变量保存 A/B panel 元素。编译器负责向量化和寄存器分配；
- 在 `2_tile_kernel/` 和 `3_full_kernel/` 中，将主展开循环与标量 cleanup 循环分开。

### 8.3 缓冲区布局

- 对于微内核，假设 A 为 `K x M` panel，B 为 `K x N` panel，按行优先或列优先打包。假设的布局必须在文件头注释中说明；
- 对于完整内核，除非算法明确要求，否则使用标准行优先 `A[M][K]`、`B[K][N]`、`C[M][N]`。

### 8.4 头注释

每个源文件必须以注释块开头，说明：

```c
// 层级: 1_micro_kernel
// 来源: OpenBLAS kernel/generic/gemmkernel_2x2.c
// 干预等级: L1
// 信息注入位置: 源码内（手写 2x2 tile 与 K cleanup）
// 角色: 2x2 微内核，K 可变
// 专家对应: OpenBLAS/BLIS 小 tile fallback
// 布局: A panel 为 Kx2 行优先，B panel 为 Kx2 行优先
// 说明: 纯 C，无 intrinsics
```

## 9. 变体选择策略

为避免组合爆炸，新增源文件时遵循以下规则：

1. **是否引入了新的结构模式或新的干预等级？** 如果是，考虑添加；
2. **是否只是现有模式的参数微调？** 如果是，优先更新现有文件，或仅保留 2-3 个代表性参数值；
3. **专家代码中是否存在对应模式？** 如果不存在，除非有明确研究理由，否则删除；
4. **是否只是优化级别效果的重复？** 不要为 O0/O2/O3/O3_aggressive 创建单独的源文件，这些是构建期变体。

### 9.1 每层最大文件数（指导值）

| 层级 | 最大文件数 | 理由 |
|---|---|---|
| `1_micro_kernel/` | 12 | L0-L3 各 2-3 个代表性 tile shape |
| `2_tile_kernel/` | 6 | 为主流 tile shape 提供 cleanup 变体 |
| `3_full_kernel/` | 8 | baseline + tiled + 每 tile shape 的 blocked + 提示 |
| `4_packing/` | 6 | 匹配 tile 宽度，并包含一个非 GEMM 类比 |
| `5_scaling/` | 3 | beta、scal、可选 clamp |
| **总计** | **~35** | 可管理，约生成 ~140 个 `.dis.s` 文件 |

## 10. 构建与可复现性

### 10.1 构建脚本

构建脚本位于：

```
scripts/extract-llvm-clang.py
scripts/extract-apple-clang.py
```

这些脚本执行以下步骤：

1. 递归收集 `corpus/compiler/sources/` 下所有 `*.c` 和 `*.cpp` 文件；
2. 用四个优化级别分别编译每个文件到临时目标文件：
   - `O0`
   - `O2`
   - `O3`
   - `O3_aggressive`（fast-math + 激进展开）
3. 反汇编每个目标文件并写入：
   - `corpus/compiler/llvm-clang/`
   - `corpus/compiler/apple-clang/`

### 10.2 C++ 源文件支持

对于 `.cpp` 文件（如 Eigen scalar fallback），构建脚本应使用 `clang++` 而非 `clang`，并传递：

```bash
-DEIGEN_DONT_VECTORIZE
-DEIGEN_NO_AUTOMATIC_RESIZING
```

以禁止 Eigen 的向量化路径和动态 resize 代码，确保生成的是标量计算核心。

### 10.3 编译器版本与标志

在本文档或配套文件中记录确切的编译器版本：

```
LLVM Clang:  （clang --version 的输出）
Apple Clang: （xcrun clang --version 的输出）
Target:      aarch64-linux-gnu
Architecture: armv8-a+simd
```

各变体的标志：

```python
VARIANTS = {
    "O0":  ["-O0"],
    "O2":  ["-O2"],
    "O3":  ["-O3"],
    "O3_aggressive": [
        "-O3",
        "-ffast-math",
        "-funroll-loops",
        "-mllvm", "-unroll-threshold=2000",
    ],
}
```

所有变体共用的标志：

```
-target aarch64-linux-gnu
-march=armv8-a+simd
-c
```

### 10.4 可复现性检查清单

在声明某个语料库版本最终确定之前，请确认：

- [ ] 所有源文件已提交；
- [ ] 每个源文件头注释包含来源、干预等级、信息注入位置；
- [ ] 构建脚本已提交并支持 `.c` 与 `.cpp`；
- [ ] `COMPILER_VERSIONS.md` 文件记录了确切的编译器版本；
- [ ] 生成的 `.dis.s` 文件已提交（或能够通过脚本确定性地重新生成）；
- [ ] `corpus/compiler/README.md` 链接到本文档。

## 11. 与专家语料库的平衡

构造完编译器语料库后，将其统计组成与专家语料库进行比较：

1. 计算两个语料库的标签频率分布；
2. 检查各层相对大小是否与专家代码大致匹配：
   - 微内核计算应占主导；
   - cleanup 和 packing 应存在但不过度；
   - 标量控制流应有限。
3. 如果某层占比过高或过低，仅在该层内增加或删除源文件。

专家语料库应包含：

- OpenBLAS `kernel/arm64/` 手写汇编；
- KleidiAI `kai/ukernels/`；
- ARM Compute Library 微内核；
- BLIS `kernels/armv8a/` 与 `kernels/armsve/` 汇编核。

## 12. 演进与版本控制

当规则或源文件集合发生变化时：

1. 更新本文档；
2. 在 `corpus/compiler/README.md` 中提升语料库版本标识；
3. 记录新语料库最终确定时的 git commit hash；
4. 不要修改已冻结实验的语料库；应创建新的实验目录。

## 13. 附录：最小代表性源文件清单

以下清单是一个平衡编译器语料库的具体起点。L0-L2 尽量来自真实世界，L3 保留人工高密度构造。

```
corpus/compiler/sources/
├── L0/
│   └── 3_full_kernel/
│       ├── polybench_sgemm_full_naive.c            (L0)
│       └── openblas_sgemm_full_naive_fallback.c    (L0-fallback)
├── L1/
│   ├── 3_full_kernel/
│   │   ├── netlib_sgemm_full_reference_axpy.c        (L1, Netlib 参考 axpy 风格)
│   │   ├── handcrafted_sgemm_full_blocked_no_pack.c  (L1, 仅分块，无 packing)
│   │   └── handcrafted_sgemm_full_blocked_goto.c     (L1, Goto 分块 + packing)
├── L2/
│   ├── 1_micro_kernel/
│   │   ├── blis_sgemm_micro_2x2_ref.c           (L0/L1, BLIS gemm_gen)
│   │   └── blis_sgemm_micro_8x12_simd_ref.c     (L2, 需 BLIS_MR_s/NR_s 配置)
│   ├── 2_tile_kernel/
│   │   └── blis_sgemm_tile_8x12_varK_cleanup.c  (L2)
│   ├── 3_full_kernel/
│   │   └── blis_sgemm_full_ref.c                (L2)
│   ├── 4_packing/
│   │   └── blis_sgemm_packm_cxk_ref.c           (L2)
│   └── 5_scaling/
│       └── blis_sgemm_scalv_ref.c               (L2)
└── L3/
    ├── 1_micro_kernel/
    │   ├── handcrafted_sgemm_micro_4x4_varK.c       (L3)
    │   ├── handcrafted_sgemm_micro_8x8_varK.c       (L3)
    │   ├── handcrafted_sgemm_micro_6x16_varK.c      (L3)
    │   ├── handcrafted_sgemm_micro_6x8x4_varK.c     (L3)
    │   ├── handcrafted_sgemm_micro_4x4_constK8.c    (L3)
    │   ├── handcrafted_sgemm_micro_8x8_constK8.c    (L3)
    │   ├── handcrafted_sgemm_micro_6x16_constK8.c   (L3)
    │   └── handcrafted_sgemm_micro_8x8_constK32.c   (L3)
    ├── 2_tile_kernel/
    │   ├── handcrafted_sgemm_tile_4x4_varK_cleanup.c   (L3)
    │   ├── handcrafted_sgemm_tile_8x8_varK_cleanup.c   (L3)
    │   ├── handcrafted_sgemm_tile_8x8_varK_full_cleanup.c (L3)
    │   └── handcrafted_sgemm_tile_6x16_varK_cleanup.c  (L3)
    ├── 3_full_kernel/
    │   ├── handcrafted_sgemm_full_naive.c           (L3)
    │   ├── handcrafted_sgemm_full_tiled.c           (L3)
    │   ├── handcrafted_sgemm_full_blocked_8x8.c     (L3)
    │   ├── handcrafted_sgemm_full_blocked_6x16.c    (L3)
    │   ├── handcrafted_sgemm_full_blocked_8x8_restrict.c (L3)
    │   └── handcrafted_sgemm_full_blocked_8x8_prefetch.c (L3)
    ├── 4_packing/
    │   └── handcrafted_conv2d_im2col.c              (L3, 非 GEMM 类比)
    └── 5_scaling/
        └── handcrafted_sgemm_beta.c                 (L3)
```

注：真实世界来源的文件需要根据各自框架的宏和类型系统进行最小化改造（例如提供 `blis_minimal.h` stub），以便 standalone 编译。改造时应尽量保留原始循环结构不变。
