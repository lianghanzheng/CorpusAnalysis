# Exp1: Compute-to-load 转换密度对比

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

会在 `Exp1/data/subcorpora/` 下生成 6 个子语料库：

- `llvm_fixed_constK.json`（K 维度编译期固定）
- `llvm_fixed_varK.json`（仅 M/N tile 固定，K 可变）
- `llvm_variable.json`
- `apple_fixed_constK.json`
- `apple_fixed_varK.json`
- `apple_variable.json`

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

### 4. 运行分析脚本

```bash
python Exp1/analyze.py
```

脚本会同时输出：

- `Exp1/transition_summary.csv`：原始三语料库对比
- `Exp1/transition_summary_by_bound.csv`：按边界条件（fixed_constK / fixed_varK / variable）细化的对比

### 5. 可选：定性验证（KWIC）

观察 `ARITH.VEC.FP` 周围的标签上下文：

```bash
python -m tools.query.cli annoted_corpus/expert_tagged.json \
    --kwic "ARITH.VEC.FP" --kwic-field fine_tag --kwic-window 3 --kwic-max 10

python -m tools.query.cli annoted_corpus/llvm-tagged.json \
    --kwic "ARITH.VEC.FP" --kwic-field fine_tag --kwic-window 3 --kwic-max 10

python -m tools.query.cli annoted_corpus/apple-tagged.json \
    --kwic "ARITH.VEC.FP" --kwic-field fine_tag --kwic-window 3 --kwic-max 10
```

## 实验文件

```
Exp1/
├── README.md                              # 本文件
├── analyze.py                             # 转换密度分析脚本
├── split_corpus_by_bound.py               # 按边界条件拆分校 Compiler 语料库
├── transition_summary.csv                 # 原始三语料库结果
├── transition_summary_by_bound.csv        # 按边界条件细化结果
└── data/                                  # 查询和处理过的数据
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

### 3. 解读

1. **K 维度固定时编译器接近专家水平（粗粒度）**
   - `llvm_fixed_constK` 的 coarse ARITH↔MEM 密度（0.2623）已非常接近 expert（0.2685），差距仅 **2.3%**。
   - `apple_fixed_constK`（0.2553）也达到 expert 的 **95%**。
   - 这说明当循环边界完全已知时，现代编译器在粗粒度计算-访存交错上已能生成与专家手写代码相近的结构。

2. **细粒度向量浮点-load 交错仍是专家优势区**
   - 即使 `fixed_constK`，LLVM 的 fine-grained 密度（0.1131）仍低于 expert（0.1277），约为 **88.6%**。
   - Apple `fixed_constK`（0.1039）约为 expert 的 **81.4%**。
   - 这表明专家在单条 `fmla` 与 load 的微观调度上仍有优势，编译器即使完全展开也倾向于形成较长的 FMA 连续块。

3. **K 维度可变显著削弱编译器向量化与交错**
   - `llvm_fixed_varK` 的 fine-grained 密度（0.0120）仅为 `llvm_fixed_constK`（0.1131）的 **10.6%**。
   - `apple_fixed_varK`（0.0702）是 `apple_fixed_constK`（0.1039）的 **67.6%**，下降幅度小于 LLVM，但仍明显。
   - 说明 K 维度是否固定是决定编译器能否进行紧密向量化 software-pipelining 的关键因素。

4. **variable-bound 场景几乎完全放弃向量交错**
   - `llvm_variable` 与 `apple_variable` 的 fine ARITH.VEC.FP ↔ MEM-LD 密度均接近 0（0.0010 / 0.0014）。
   - 这与前文一致：边界完全未知时，编译器退化为保守的标量循环。

**在细粒度向量浮点-load 交错上专家仍有优势；在粗粒度上，只有当编译器面对不完全固定的循环边界时，专家优势才显著**。

### 4. 局限

- 本实验仍为**宏观语料库层面**的对比，未控制单个函数/内核的尺度差异。
- 专家语料包含更多函数（640 vs 12/12/20），但语料整体已聚焦在单精度浮点矩阵乘法上。
- 未区分 prefetched load 与普通 load 对软件流水效果的差异。
- 未进一步区分不同 tile 尺寸（4x4、6x16、8x8）与优化级别（O0/O2/O3/aggressive）的影响。
