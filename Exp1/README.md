# Exp1: Compute-to-load 转换密度对比

> **归档说明**：Exp1 已于 commit `eae78ce409e01ab2924060d8695047d1a31bb4d6` 冻结。本目录后续不再接受代码或数据修改，仅保留为可复现的历史快照。详见 [`ARCHIVE.md`](./ARCHIVE.md)。

## 目标

验证在 AArch64 单精度浮点矩阵乘法（sGEMM）微内核中，**专家手写汇编比编译器生成代码具有更高的 compute-to-load 转换密度**，这反映了专家通过软件流水将向量浮点运算与访存指令更紧密地交错，以隐藏访存延迟。

本实验基于项目已有的三级标签体系（coarse / second_level / fine），在**语料库宏观层面**比较三组语料，并进一步按编译器生成代码的**边界条件**做细化：

- `expert_tagged.json`：手写专家汇编（KleidiAI / OpenBLAS）
- `llvm-tagged.json` / `apple-tagged.json`：编译器生成代码
  - `fixed_bound_tile_constK_*`：M/N/K 均在编译期固定
  - `fixed_bound_tile_varK_*`：仅 M/N tile 固定，K 运行时可变
  - `variable_bound_*`：典型通用实现，边界完全运行时确定

## 复现方法

### 1. 获取数据（使用本项目 CLI 导出 2-gram CSV）

在仓库根目录执行以下命令，为每个语料库导出粗粒度（coarse_tag）和细粒度（fine_tag）的 2-gram：

```bash
mkdir -p Exp1/data

python -m tools.query.cli annoted_corpus/expert_tagged.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/expert_fine_bigrams.csv

python -m tools.query.cli annoted_corpus/expert_tagged.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/expert_coarse_bigrams.csv

python -m tools.query.cli annoted_corpus/llvm-tagged.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/llvm_fine_bigrams.csv

python -m tools.query.cli annoted_corpus/llvm-tagged.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/llvm_coarse_bigrams.csv

python -m tools.query.cli annoted_corpus/apple-tagged.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/apple_fine_bigrams.csv

python -m tools.query.cli annoted_corpus/apple-tagged.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/apple_coarse_bigrams.csv
```

### 2. 按边界条件拆分校 Compiler 语料库

编译器语料中的文件名以 `fixed_bound_` 或 `variable_bound_` 开头，分别代表循环边界在编译期已知和未知的两类实现。运行拆分脚本：

```bash
python Exp1/split_corpus_by_bound.py
```

会在 `Exp1/data/subcorpora/` 下生成 12 个子语料库（每个 bound 类型都有 O3+ 过滤版本）：

- `llvm_fixed_constK.json`
- `llvm_fixed_constK_o3plus.json`
- `llvm_fixed_varK.json`
- `llvm_fixed_varK_o3plus.json`
- `llvm_variable.json`
- `llvm_variable_o3plus.json`
- `apple_fixed_constK.json`
- `apple_fixed_constK_o3plus.json`
- `apple_fixed_varK.json`
- `apple_fixed_varK_o3plus.json`
- `apple_variable.json`
- `apple_variable_o3plus.json`

### 3. 导出子语料库的 bigram CSV

```bash
mkdir -p Exp1/data/subcorpora_ngrams

# LLVM fixed_constK / fixed_varK / variable
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_constK.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_constK_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_constK.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_constK_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_varK.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_varK_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_varK.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_varK_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_variable.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_variable_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_variable.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_variable_coarse_bigrams.csv

# Apple fixed_constK / fixed_varK / variable
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_constK.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_constK_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_constK.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_constK_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_varK.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_varK_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_varK.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_varK_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_variable.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_variable_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_variable.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_variable_coarse_bigrams.csv
```

### 4. 导出 O3+ 子语料库的 bigram CSV

仅保留 `_O3` 与 `_O3_aggressive` 文件，排除 O0 / O2：

```bash
# LLVM O3+
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_constK_o3plus.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_constK_o3plus_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_constK_o3plus.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_constK_o3plus_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_varK_o3plus.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_varK_o3plus_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_varK_o3plus.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_varK_o3plus_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_variable_o3plus.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_variable_o3plus_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_variable_o3plus.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_variable_o3plus_coarse_bigrams.csv

# Apple O3+
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_constK_o3plus.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_constK_o3plus_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_constK_o3plus.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_constK_o3plus_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_varK_o3plus.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_varK_o3plus_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_varK_o3plus.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_varK_o3plus_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_variable_o3plus.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_variable_o3plus_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_variable_o3plus.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_variable_o3plus_coarse_bigrams.csv
```

### 5. 运行分析脚本

```bash
python Exp1/analyze.py
```

脚本会同时输出：

- `Exp1/transition_summary.csv`：原始三语料库对比
- `Exp1/transition_summary_by_bound.csv`：按边界条件（fixed_constK / fixed_varK / variable）细化的对比
- `Exp1/transition_summary_o3plus.csv`：O3+ 过滤后的细化对比

### 6. 可选：定性验证（KWIC）

观察 `ARITH.VEC.FP` 周围的标签上下文：

```bash
python -m tools.query.cli annoted_corpus/expert_tagged.json \
    --kwic "ARITH.VEC.FP" --kwic-field fine_tag --kwic-window 3 --kwic-max 10

python -m tools.query.cli annoted_corpus/llvm-tagged.json \
    --kwic "ARITH.VEC.FP" --kwic-field fine_tag --kwic-window 3 --kwic-max 10

python -m tools.query.cli annoted_corpus/apple-tagged.json \
    --kwic "ARITH.VEC.FP" --kwic-field fine_tag --kwic-window 3 --kwic-max 10
```

### 7. 绘制归一化对比图

```bash
python Exp1/plot_normalized.py
```

会生成 `Exp1/normalized_comparison.png`：以 expert 为基线（=1.0，黑色虚线），将各编译器分组的 compute-to-load 转换密度以水平柱状图展示；蓝色代表 LLVM，橙色代表 Apple，斜线填充代表 O3+。

![normalized comparison](normalized_comparison.png)

## 实验文件

```
Exp1/
├── README.md                              # 本文件
├── analyze.py                             # 转换密度分析脚本
├── split_corpus_by_bound.py               # 按边界条件与优化级别拆分校 Compiler 语料库
├── plot_normalized.py                     # 归一化对比图绘制脚本
├── transition_summary.csv                 # 原始三语料库结果
├── transition_summary_by_bound.csv        # 按边界条件细化结果
├── transition_summary_o3plus.csv          # O3+ 过滤后的细化结果
├── normalized_comparison.png              # 归一化对比图
└── data                                   # 查询和处理过的数据
```

## 结论

### 1. 原始三语料库对比

| 指标 | expert | llvm | apple |
|---|---:|---:|---:|
| 总指令数 | 23,396 | 8,983 | 11,642 |
| coarse ARITH↔MEM 转换密度 | **0.2685** | 0.1958 | 0.1934 |
| fine ARITH.VEC.FP ↔ MEM-LD 转换密度 | **0.1277** | 0.0461 | 0.0540 |
| second-level ARITH.VEC ↔ MEM-LD 转换密度 | **0.1287** | 0.0461 | 0.0552 |

### 2. 按边界条件细化对比

| 指标 | expert | llvm_fixed_constK | llvm_fixed_varK | llvm_variable | apple_fixed_constK | apple_fixed_varK | apple_variable |
|---|---:|---:|---:|---:|---:|---:|---:|
| 总指令数 | 23,396 | 3,371 | 2,491 | 3,121 | 3,284 | 4,018 | 4,340 |
| coarse ARITH↔MEM 转换密度 | **0.2685** | 0.2623 | 0.1827 | 0.1346 | 0.2553 | 0.2258 | 0.1166 |
| fine ARITH.VEC.FP ↔ MEM-LD 转换密度 | **0.1277** | 0.1131 | 0.0120 | 0.0010 | 0.1039 | 0.0702 | 0.0014 |
| second-level ARITH.VEC ↔ MEM-LD 转换密度 | **0.1287** | 0.1131 | 0.0120 | 0.0010 | 0.1039 | 0.0737 | 0.0014 |

### 3. O3+ 过滤后的细化对比

排除 O0 / O2，仅保留 O3 / O3_aggressive：

| 指标 | expert | llvm_fixed_constK_o3plus | llvm_fixed_varK_o3plus | llvm_variable_o3plus | apple_fixed_constK_o3plus | apple_fixed_varK_o3plus | apple_variable_o3plus |
|---|---:|---:|---:|---:|---:|---:|---:|
| 总指令数 | 23,396 | 1,250 | 374 | 1,780 | 1,165 | 1,895 | 2,988 |
| coarse ARITH↔MEM 转换密度 | **0.2685** | **0.3387** | 0.0643 | 0.0697 | **0.3376** | 0.2513 | 0.0710 |
| fine ARITH.VEC.FP ↔ MEM-LD 转换密度 | 0.1277 | **0.2730** | 0.0536 | 0.0011 | **0.2723** | 0.1436 | 0.0017 |
| second-level ARITH.VEC ↔ MEM-LD 转换密度 | 0.1287 | **0.2730** | 0.0536 | 0.0011 | **0.2723** | 0.1510 | 0.0017 |

### 4. 解读

1. **O3+ fixed_constK 的 compute-to-load 密度反超专家**
   - LLVM `fixed_constK_o3plus` 的 fine-grained 密度（0.2730）是 expert（0.1277）的 **2.14 倍**。
   - Apple `fixed_constK_o3plus`（0.2723）是 expert 的 **2.13 倍**。
   - 粗粒度 ARITH↔MEM 密度也显著高于 expert（0.3387 vs 0.2685；0.3376 vs 0.2685）。
   - 这说明：在循环边界完全已知且开启最高优化时，编译器生成的代码比专家手写代码更频繁地交错计算与访存。

2. **O3+ fixed_varK 仍落后于 fixed_constK**
   - LLVM `fixed_varK_o3plus` 的 fine-grained 密度（0.0536）仅为 `fixed_constK_o3plus`（0.2730）的 **19.6%**。
   - Apple `fixed_varK_o3plus`（0.1436）是 `fixed_constK_o3plus`（0.2723）的 **52.7%**。
   - 说明即使排除 O0/O2，K 维度是否固定仍是决定编译器能否生成紧密 software-pipelining 的关键。

3. **variable-bound 在 O3+ 下仍几乎无向量交错**
   - `llvm_variable_o3plus` 与 `apple_variable_o3plus` 的 fine ARITH.VEC.FP ↔ MEM-LD 密度仍接近 0。
   - 说明通用实现（边界运行时确定）下，O3 优化不足以触发紧密的向量化交错。

4. **对声明的再修正**
   - 早期“专家转换密度更高”的结论在 **fixed_constK + O3+** 场景下被逆转。
   - 更准确的说法是：**专家代码的转换密度稳定地高于编译器在边界不完全已知或低优化级别下的输出；但当编译器获得完全固定的循环边界并开启 O3+ 优化时，其生成的 micro-kernel 可以达到甚至超过专家的 compute-to-load 转换密度**。
   - 这提示 C3 若作为“专家优于编译器”的普适性声明，需要限定边界条件；在 ideal 条件下，编译器已能在该指标上追平或反超。

### 5. 局限

- 本实验仍为**宏观语料库层面**的对比，未控制单个函数/内核的尺度差异。
- O3+ `fixed_constK` 子集仅含 6 个函数，样本量较小。
- 专家语料包含更多函数（640 vs 6/6/10），但语料整体已聚焦在单精度浮点矩阵乘法上。
- 转换密度高不等于性能高；未考虑寄存器压力、load 延迟隐藏、指令吞吐、cache 行为等因素。
- 未区分 prefetched load 与普通 load 对软件流水效果的差异。
- 未进一步区分 O3 与 O3_aggressive 的差异。
