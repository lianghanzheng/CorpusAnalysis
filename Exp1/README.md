# Exp1: C3 compute-to-load 转换密度对比

## 目标

验证在 AArch64 单精度浮点矩阵乘法（sGEMM）微内核中，**专家手写汇编比编译器生成代码具有更高的 compute-to-load 转换密度**，这反映了专家通过软件流水将向量浮点运算与访存指令更紧密地交错，以隐藏访存延迟。

本实验基于项目已有的三级标签体系（coarse / second_level / fine），在**语料库宏观层面**比较三组语料，并进一步按编译器生成代码的**边界条件**（fixed_bound vs variable_bound）做细化：

- `expert_tagged.json`：手写专家汇编（KleidiAI / OpenBLAS）
- `llvm-tagged.json` / `apple-tagged.json`：编译器生成代码
  - `fixed_bound_*`：循环边界在编译期已知，编译器可进行激进优化
  - `variable_bound_*`：循环边界运行时传入，编译器通常生成保守代码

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

会在 `Exp1/data/subcorpora/` 下生成：

- `llvm_fixed_bound.json`
- `llvm_variable_bound.json`
- `apple_fixed_bound.json`
- `apple_variable_bound.json`

### 3. 导出子语料库的 bigram CSV

```bash
mkdir -p Exp1/data/subcorpora_ngrams

# LLVM fixed / variable
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_bound.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_fixed_bound.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_fixed_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_variable_bound.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_variable_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/llvm_variable_bound.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/llvm_variable_coarse_bigrams.csv

# Apple fixed / variable
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_bound.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_fixed_bound.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_fixed_coarse_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_variable_bound.json \
    --ngram 2 --ngram-field fine_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_variable_fine_bigrams.csv
python -m tools.query.cli Exp1/data/subcorpora/apple_variable_bound.json \
    --ngram 2 --ngram-field coarse_tag --ngram-top 500 \
    -o Exp1/data/subcorpora_ngrams/apple_variable_coarse_bigrams.csv
```

### 4. 运行分析脚本

```bash
python Exp1/analyze.py
```

脚本会同时输出：

- `Exp1/transition_summary.csv`：原始三语料库对比
- `Exp1/transition_summary_by_bound.csv`：按 fixed / variable 边界条件细化的对比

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
├── analyze.py              # 转换密度分析脚本
├── split_corpus_by_bound.py               # 按 fixed/variable 拆分校 Compiler 语料库
├── transition_summary.csv                 # 原始三语料库结果
├── transition_summary_by_bound.csv        # 按边界条件细化结果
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

| 指标 | expert | llvm_fixed | llvm_variable | apple_fixed | apple_variable |
|---|---:|---:|---:|---:|---:|
| 总指令数 | 23,396 | 5,862 | 3,121 | 7,302 | 4,340 |
| coarse ARITH↔MEM 转换密度 | **0.2685** | 0.2285 | 0.1346 | 0.2390 | 0.1166 |
| fine ARITH.VEC.FP ↔ MEM-LD 转换密度 | **0.1277** | 0.0701 | 0.0010 | 0.0853 | 0.0014 |
| second-level ARITH.VEC ↔ MEM-LD 转换密度 | **0.1287** | 0.0701 | 0.0010 | 0.0872 | 0.0014 |

### 3. 解读

1. **固定边界显著释放编译器的交错能力**
   - LLVM fixed 的 fine-grained compute-to-load 密度（0.0701）是 LLVM variable（0.0010）的 **70 倍**。
   - Apple fixed（0.0853）是 Apple variable（0.0014）的 **61 倍**。
   - 这说明循环边界未知时，编译器几乎完全放弃向量浮点运算与 load 的交错优化。

2. **专家优势在固定边界场景下仍然成立**
   - 即使与 fixed-bound compiler 比较，expert 的 fine-grained 转换密度仍约为 LLVM fixed 的 **1.82 倍**、Apple fixed 的 **1.50 倍**。
   - 在粗粒度（ARITH↔MEM）上，expert 约为 LLVM fixed 的 **1.17 倍**、Apple fixed 的 **1.12 倍**。
   - 这支持 C3 的核心论断：即便排除边界未知带来的保守性，专家在指令级软件流水上仍优于编译器。

3. **variable-bound 场景解释了部分“专家 vs 编译器”差距**
   - 原始对比中 expert 是 LLVM 整体的 **2.77 倍**；拆开后，expert 对 LLVM fixed 仅 **1.82 倍**。
   - 因此，早期结论需要修正：专家优势并非完全来自“编译器不会软件流水”，而是“编译器在边界未知时无法/不愿生成紧密交错的向量化代码”。

4. **KWIC 观察**
   - 专家代码：`MEM-LD.SCALAR ARITH.VEC.FP MEM-LD.SCALAR | ARITH.VEC.FP | ...` 呈现规律交错。
   - 编译器 fixed-bound：可见 `ARITH.VEC.FP` 与 `MEM-LD.SCALAR` 交错，但连续 FMA 块更长。
   - 编译器 variable-bound：`ARITH.VEC.FP` 出现极少，上下文以标量运算与控制流为主。

### 4. 局限

- 本实验仍为**宏观语料库层面**的对比，未控制单个函数/内核的尺度差异。
- 专家语料包含更多函数（640 vs 24/20），但语料整体已聚焦在单精度浮点矩阵乘法上。
- fixed-bound 内部还可进一步拆分为 `tile_constK` 与 `tile_varK`，未来可观察 K 维度是否固定对交错密度的影响。
- 未区分 prefetched load 与普通 load 对软件流水效果的差异。
