# Exp1 归档说明

本文件记录 Exp1 实验的冻结状态。Exp1 作为初步探索性 demo 已完成，后续方法改进将在新的实验目录（如 Exp2）中进行，避免破坏本实验的可复现性。

## 冻结元信息

| 项目 | 内容 |
|---|---|
| 实验目录 | `Exp1/` |
| 冻结日期 | 2026-06-19 |
| 所属分支 | `exp/simple-case` |
| 冻结 commit | `eae78ce409e01ab2924060d8695047d1a31bb4d6` |
| 父 commit | `b2a97e6 [Exp1] Add summary and fututher work` |

**重要**：若需完全复现 Exp1 的结果，请确保工作树处于上述 commit。后续 commit 可能修改 `corpus/compiler/sources/` 的目录结构或 `Exp1/` 的分析脚本，导致结果不可直接比较。

## 复现 Exp1 所需的文件

### 分析脚本

- `Exp1/analyze.py`：计算 2-gram 转换密度，输出 `transition_summary*.csv`。
- `Exp1/split_corpus_by_bound.py`：按边界条件拆分 compiler 语料库。
- `Exp1/plot_normalized.py`：绘制归一化对比图。
- `Exp1/plot_further_ngrams.py`：绘制 2-gram / 3-gram 模式对比图。

### 数据与语料

- `annoted_corpus/expert_tagged.json`
- `annoted_corpus/llvm-tagged.json`
- `annoted_corpus/apple-tagged.json`
- `Exp1/data/` 及其子目录下的 CSV 和 JSON 文件
- `corpus/compiler/sources/` 目录（截至冻结 commit 的结构）
- `corpus/compiler/llvm-clang/*.dis.s`
- `corpus/compiler/apple-clang/*.dis.s`
- `corpus/expert/*.dis.s`

### 生成 compiler 语料的脚本

- `scripts/extract-llvm-clang.py`
- `scripts/extract-apple-clang.py`

上述脚本从 `corpus/compiler/sources/` 编译 C 源码并导出 `.dis.s` 文件。冻结时的编译参数见脚本内的 `VARIANTS` 列表。

## 冻结时的语料库结构

### Compiler sources

截至冻结 commit，`corpus/compiler/sources/` 的目录结构如下：

```
corpus/compiler/sources/
├── variable_bound/
│   ├── sgemm_naive.c
│   ├── sgemm_tiled.c
│   ├── sgemm_unrolled.c
│   ├── sgemm_restrict.c
│   └── conv2d_im2col.c
├── fixed_bound/
│   ├── tile_varK/
│   │   ├── sgemm_micro_4x4.c
│   │   ├── sgemm_micro_8x8.c
│   │   └── sgemm_micro_6x16.c
│   └── tile_constK/
│       ├── sgemm_micro_4x4_k8.c
│       ├── sgemm_micro_8x8_k8.c
│       └── sgemm_micro_6x16_k8.c
```

该结构按“编译期边界已知程度”分类：

- `variable_bound/`：M/N/K 全部运行时才确定。
- `fixed_bound/tile_varK/`：M/N tile 尺寸固定，K 运行时可变。
- `fixed_bound/tile_constK/`：M/N tile 尺寸固定，K 编译期固定为 8。

### 拆分后的子语料库

`Exp1/split_corpus_by_bound.py` 会生成以下 JSON 文件（位于 `Exp1/data/subcorpora/`）：

- `llvm_fixed_constK.json` / `llvm_fixed_constK_o3plus.json`
- `llvm_fixed_varK.json` / `llvm_fixed_varK_o3plus.json`
- `llvm_variable.json` / `llvm_variable_o3plus.json`
- `apple_fixed_constK.json` / `apple_fixed_constK_o3plus.json`
- `apple_fixed_varK.json` / `apple_fixed_varK_o3plus.json`
- `apple_variable.json` / `apple_variable_o3plus.json`

其中 `_o3plus` 子集仅包含 `_O3` 和 `_O3_aggressive` 优化级别，排除 `_O0` 和 `_O2`。

### Expert 语料

- `corpus/expert/` 下的 OpenBLAS 和 KleidiAI 汇编文件。
- 主要包含 `sgemm_kernel_*`、`sgemm_ncopy_*`、`sgemm_tcopy_*`、`sgemm_beta` 以及 KleidiAI 的 `kai_matmul_*` 函数。

## 关键结果摘要

Exp1 的核心发现已记录在 `Exp1/README.md` 和 `Exp1/FurtherWork.md` 中，此处仅做概要：

1. 在宏观全量语料层面，expert 的 compute-to-load 转换密度高于 compiler。
2. 当控制循环边界并仅取 O3+ 优化时，compiler 的 `fixed_constK` 子集在 2-gram `ARITH ↔ MEM` 密度上追平甚至反超 expert。
3. 该“反超”主要由**尺度不匹配**造成：compiler 子集是剥离了循环/边界/打包的理想微内核，而 expert 语料是完整 BLAS 内核。
4. 2-gram 指标过于局部，完整的 load-compute-store 流水线需要 3-gram 分析。
5. `ARITH-MEM` 之外，`ARITH → ARITH` burst、`MEM → MEM` burst、prefetch、标量控制流等模式同样统计显著。

## 已知局限

Exp1 的局限在 `Exp1/FurtherWork.md` 中有详细说明，主要包括：

1. **尺度不匹配**：compiler `fixed_constK_o3plus` 仅含 6 个理想微内核函数，而 expert 语料含 640 个完整函数。
2. **语料库构建非平衡设计**：`fixed_constK` 是为弥补 `variable_bound` 结果过差而事后加入的，属于“水多加面、面多加水”。
3. **缺少功能对应**：compiler 侧缺少与 expert `ncopy`/`tcopy`/`beta` 对应的 packing / scaling 函数。
4. **variable_bound 质量过低**：`sgemm_tiled.c` 等文件内层仍是标量 1×1 点积，未给编译器提供显式微内核结构。
5. **2-gram 过于局部**：无法区分真实流水线与孤立相邻转换。
6. **未结合性能数据**：转换密度高不等于实际性能高。

## 后续工作

后续改进将在新的实验目录（建议 `Exp2/`）中开展，方向包括：

1. 按 **GEMM 功能层级** 重构 compiler sources：
   - `micro_kernel/`：核心计算体（对应原 `fixed_bound/tile_*`）
   - `tile_kernel/`：固定 tile + K cleanup
   - `full_kernel/`：完整 sGEMM（对应原 `variable_bound`）
   - `packing/`：对应 expert `ncopy`/`tcopy`
   - `scaling/`：对应 expert `beta`
2. 为 expert 函数增加 region 标注（`MICRO_KERNEL` / `CLEANUP` / `PACKING` 等），实现同尺度对比。
3. 扩展 3-gram 流水线指标。
4. 结合目标硬件上的实际性能数据验证语言学指标。

## 引用 Exp1

若在其他地方引用 Exp1 的结果，建议注明：

> Exp1 结果来自 commit `eae78ce409e01ab2924060d8695047d1a31bb4d6`（分支 `exp/simple-case`），为一个初步探索性 demo，其方法局限与后续改进方向见 `Exp1/FurtherWork.md`。

## 复现检查清单

- [ ] 切换到 `exp/simple-case` 分支。
- [ ] `git reset --hard eae78ce409e01ab2924060d8695047d1a31bb4d6` 或确认 HEAD 为该 commit。
- [ ] 确认 `corpus/compiler/sources/` 结构与本文件一致。
- [ ] 按 `Exp1/README.md` 第 1-5 步运行 CLI 和分析脚本。
- [ ] 对比生成的 `transition_summary*.csv` 与 `Exp1/README.md` 中的表格。
