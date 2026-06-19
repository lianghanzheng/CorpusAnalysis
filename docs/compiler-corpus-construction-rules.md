# 编译器语料库 C 源代码构造规则

## 1. 目的

本文档定义了 ARM AArch64 GEMM 微内核研究中，编译器生成汇编语料库的 C
源代码构造规则。该语料库通过使用 Clang/LLVM 和 Apple Clang 在多个优化级别下编译手写
C 源文件，然后反汇编生成的目标文件得到。

本规则旨在确保：

- 编译器语料库能够与专家手写汇编（OpenBLAS、KleidiAI、ARM Compute Library）**具有可比性**；
- 源代码集合**具有代表性**，同时避免组合爆炸；
- 构造过程在不同机器和不同 commit 之间**可复现**。

## 2. 高层原则

### 2.1 按功能层级组织

源文件按照其在完整 GEMM 实现中扮演的**角色**进行分组，而不是按照编译期已知信息的多少。层级划分如下：

| 层级 | 角色 | 专家代码对应部分 |
|---|---|---|
| `1_micro_kernel/` | 最内层计算核心 | `kernel_*` 的核心循环 |
| `2_tile_kernel/` | 固定 tile 并包含 cleanup | 核心循环 + K/M/N cleanup |
| `3_full_kernel/` | 完整 GEMM 驱动 | 完整 `kernel_*` 函数 |
| `4_packing/` | 数据布局转换 | `ncopy_*`、`tcopy_*`、im2col |
| `5_scaling/` | 输出后处理 | `beta`、clamp |

### 2.2 纯 C，不使用 intrinsics 和内联汇编

所有源文件必须使用**标准 C** 编写，不得包含：

- NEON/SVE intrinsics；
- 内联汇编；
- 改变抽象语义的编译器特定属性（例如 `__attribute__((optimize))`）。

允许使用的提示仅限于向编译器暴露信息：

- `restrict`；
- `__builtin_assume_aligned`；
- `__builtin_prefetch`；
- 局部缓冲区上的 `__attribute__((aligned(N)))`。

### 2.3 代表性而非穷举性

源代码集合必须覆盖专家代码中**结构不同的模式**，而不是覆盖所有可能的参数组合。避免将 tile shape、K 长度、优化提示和边界策略做笛卡尔积式扩展。

### 2.4 可复现构建

每个 `.dis.s` 文件必须能够从以下要素派生：

- 已提交的 C 源文件；
- 已提交的构建脚本；
- 文档化的编译器版本和目标三元组。

## 3. 目录结构

```
corpus/compiler/sources/
├── 1_micro_kernel/
├── 2_tile_kernel/
├── 3_full_kernel/
├── 4_packing/
└── 5_scaling/
```

层级编号（`1_`、`2_`、……）是强制的，这样生成的 `.dis.s` 文件名会按角色排序，脚本也能从文件名中识别层级。

## 4. 层级定义与规则

### 4.1 `1_micro_kernel/`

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

- `4x4`  – OpenBLAS 小核心微内核；
- `8x8`  – OpenBLAS ARM64 NEON 微内核；
- `6x16` – KleidiAI 主流微内核；
- `6x8x4`– KleidiAI 张量 tile 风格。

**K 长度策略**：

- `_varK`：保持循环通用；
- `_constK`：使用 2 的幂或专家展开中常见的 K 值（8、16、32、64）。不要为每个 K 值都创建文件。

### 4.2 `2_tile_kernel/`

**定义**：固定 M×N tile 的核函数，K 在运行时可变，并且函数包含 **K cleanup** 和/或 **部分 M/N tile 处理**。

**规则**：

- 函数名：`sgemm_tile_<M>x<N>_varK[_cleanup|_full_cleanup]`；
- 必须至少包含一条 cleanup 路径（K % unroll_factor、M % M_tile 或 N % N_tile）；
- 不得包含 M/N tiling 的外层循环（那属于 `3_full_kernel/`）；
- 应与专家 `kernel_*` 函数的内部主体可比。

**代表性变体**：

- 仅 K cleanup；
- K + M/N 部分 tile cleanup。

### 4.3 `3_full_kernel/`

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

### 4.4 `4_packing/`

**定义**：将 A/B 矩阵复制或转换成适合微内核处理的布局的函数。

**规则**：

- 函数名：`sgemm_<op>_<width>` 或 `conv2d_im2col`；
- 必须是内存带宽受限，几乎不包含浮点计算；
- 宽度应与 `1_micro_kernel/` 中使用的微内核 tile 宽度匹配。

**代表性函数**：

- `sgemm_ncopy_4`、`sgemm_ncopy_8`；
- `sgemm_tcopy_8`、`sgemm_tcopy_16`；
- `conv2d_im2col`（作为非 GEMM 的 packing 类比）。

### 4.5 `5_scaling/`

**定义**：输出后处理，例如 C = beta * C 或 clamping。

**规则**：

- 函数名：`sgemm_<op>`；
- 必须简单且规则。

**代表性函数**：

- `sgemm_beta`；
- `sgemm_clamp`（可选）。

## 5. 文件命名规范

每个 C 源文件名必须能从其层级、函数和参数派生：

```
<layer>_<function-description>.c
```

示例：

```
1_micro_kernel/sgemm_micro_8x8_varK.c
1_micro_kernel/sgemm_micro_6x16_constK8.c
2_tile_kernel/sgemm_tile_8x8_varK_cleanup.c
3_full_kernel/sgemm_full_blocked_8x8_restrict.c
4_packing/sgemm_ncopy_8.c
5_scaling/sgemm_beta.c
```

构建脚本通过将 `/` 替换为 `_` 并在末尾追加优化级别后缀，生成对应的 `.dis.s` 文件名。

## 6. 代码风格与约束

### 6.1 数据类型

- 除非单独研究双精度，否则所有操作数使用 `float`；
- 循环索引和大小使用 `int`。

### 6.2 循环结构

- 在 `1_micro_kernel/` 中，使用标量临时变量保存 A/B panel 元素。编译器负责向量化和寄存器分配；
- 在 `2_tile_kernel/` 和 `3_full_kernel/` 中，将主展开循环与标量 cleanup 循环分开。

### 6.3 缓冲区布局

- 对于微内核，假设 A 为 `K x M` panel，B 为 `K x N` panel，按行优先或列优先打包。假设的布局必须在文件头注释中说明；
- 对于完整内核，除非算法明确要求，否则使用标准行优先 `A[M][K]`、`B[K][N]`、`C[M][N]`。

### 6.4 头注释

每个源文件必须以注释块开头，说明：

```c
// 层级: 1_micro_kernel
// 角色: 8x8 外积微内核，K 可变
// 专家对应: OpenBLAS sgemm_kernel_8x8 核心循环
// 布局: A panel 为 Kx8 行优先，B panel 为 Kx8 行优先
// 说明: 纯 C，无 intrinsics
```

## 7. 变体选择策略

为避免组合爆炸，新增源文件时遵循以下规则：

1. **是否引入了新的结构模式？** 如果是，考虑添加；
2. **是否只是现有模式的参数微调？** 如果是，优先更新现有文件，或仅保留 2-3 个代表性参数值；
3. **专家代码中是否存在对应模式？** 如果不存在，除非有明确研究理由，否则删除；
4. **是否只是优化级别效果的重复？** 不要为 O0/O2/O3/O3_aggressive 创建单独的源文件，这些是构建期变体。

### 7.1 每层最大文件数（指导值）

| 层级 | 最大文件数 | 理由 |
|---|---|---|
| `1_micro_kernel/` | 10 | 覆盖 3-4 种 tile shape 和 2-3 种 K 策略 |
| `2_tile_kernel/` | 5 | 为主流 tile shape 提供 cleanup 变体 |
| `3_full_kernel/` | 8 | baseline + tiled + 每 tile shape 的 blocked + 提示 |
| `4_packing/` | 5 | 匹配 tile 宽度，并包含一个非 GEMM 类比 |
| `5_scaling/` | 2 | beta 和可选的 clamp |
| **总计** | **~30** | 可管理，约生成 ~120 个 `.dis.s` 文件 |

## 8. 构建与可复现性

### 8.1 构建脚本

构建脚本位于：

```
scripts/extract-llvm-clang.py
scripts/extract-apple-clang.py
```

这些脚本执行以下步骤：

1. 递归收集 `corpus/compiler/sources/` 下所有 `*.c` 文件；
2. 用四个优化级别分别编译每个文件到临时目标文件：
   - `O0`
   - `O2`
   - `O3`
   - `O3_aggressive`（fast-math + 激进展开）
3. 反汇编每个目标文件并写入：
   - `corpus/compiler/llvm-clang/`
   - `corpus/compiler/apple-clang/`

### 8.2 编译器版本与标志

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

### 8.3 可复现性检查清单

在声明某个语料库版本最终确定之前，请确认：

- [ ] 所有源文件已提交；
- [ ] 构建脚本已提交；
- [ ] `COMPILER_VERSIONS.md` 文件记录了确切的编译器版本；
- [ ] 生成的 `.dis.s` 文件已提交（或能够通过脚本确定性地重新生成）；
- [ ] `corpus/compiler/README.md` 链接到本文档。

## 9. 与专家语料库的平衡

构造完编译器语料库后，将其统计组成与专家语料库进行比较：

1. 计算两个语料库的标签频率分布；
2. 检查各层相对大小是否与专家代码大致匹配：
   - 微内核计算应占主导；
   - cleanup 和 packing 应存在但不过度；
   - 标量控制流应有限。
3. 如果某层占比过高或过低，仅在该层内增加或删除源文件。

## 10. 演进与版本控制

当规则或源文件集合发生变化时：

1. 更新本文档；
2. 在 `corpus/compiler/README.md` 中提升语料库版本标识；
3. 记录新语料库最终确定时的 git commit hash；
4. 不要修改已冻结实验的语料库；应创建新的实验目录。

## 11. 附录：最小代表性源文件清单

以下清单是一个平衡编译器语料库的具体起点。可根据专家语料库统计结果进行调整。

```
corpus/compiler/sources/
├── 1_micro_kernel/
│   ├── sgemm_micro_4x4_varK.c
│   ├── sgemm_micro_8x8_varK.c
│   ├── sgemm_micro_6x16_varK.c
│   ├── sgemm_micro_6x8x4_varK.c
│   ├── sgemm_micro_4x4_constK8.c
│   ├── sgemm_micro_8x8_constK8.c
│   ├── sgemm_micro_6x16_constK8.c
│   └── sgemm_micro_8x8_constK32.c
├── 2_tile_kernel/
│   ├── sgemm_tile_4x4_varK_cleanup.c
│   ├── sgemm_tile_8x8_varK_cleanup.c
│   ├── sgemm_tile_8x8_varK_full_cleanup.c
│   └── sgemm_tile_6x16_varK_cleanup.c
├── 3_full_kernel/
│   ├── sgemm_full_naive.c
│   ├── sgemm_full_tiled.c
│   ├── sgemm_full_blocked_8x8.c
│   ├── sgemm_full_blocked_6x16.c
│   ├── sgemm_full_blocked_8x8_restrict.c
│   └── sgemm_full_blocked_8x8_prefetch.c
├── 4_packing/
│   ├── sgemm_ncopy_4.c
│   ├── sgemm_ncopy_8.c
│   ├── sgemm_tcopy_8.c
│   ├── sgemm_tcopy_16.c
│   └── conv2d_im2col.c
└── 5_scaling/
    └── sgemm_beta.c
```
