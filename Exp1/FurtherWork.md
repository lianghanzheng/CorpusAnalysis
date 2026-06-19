# Exp1: Further Work

本文件汇总当前实验在方法上的局限，以及 2-gram / 3-gram 视角下除 "compute-to-load" 流水线之外值得关注的统计模式。
现有实验的性质定位为**初步探索性 demo**，并总结实验的不足之处和未来改进方向。

## 1. 核心方法局限：语料库构建问题

### 1.1 尺度不匹配：微内核 vs 完整 BLAS 内核

当前对比中最强的反差出现在 **compiler `fixed_constK + O3+` 在ARITH-MEM这个2-gram结构占比上反超 expert**。这个结果需要谨慎解读，因为它背后存在显著的**代码尺度（code scale）不匹配**：

- **Compiler `fixed_constK` 子集**来自循环边界完全已知、仅保留 O3 / O3_aggressive 的 C 微内核。这些文件通常只包含最核心的 FP 计算循环体，几乎没有边界处理、拷贝或打包（packing）逻辑。
- **Compiler `variable_bound` 子集**又是通用的、没有微内核的实现，编译优化极为保守。Compiler语料之所以表现出这种奇怪的形态，是初期语料库规划的不周到导致的：最开始只有variable_bound类型的C源码，这导致compiler语料在指标上大幅落后，因此加入了微内核的 `fixed_constK`。本质上是一种水多加面，面多加水的结果而非平衡设计过的良好语料选取。
- **Expert 语料（KleidiAI / OpenBLAS）**是完整的 sGEMM 内核实现，除了核心 micro-kernel 外，还包括：
  - K 边界余数处理（cleanup loops）
  - A/B 矩阵打包与拷贝
  - 地址/索引更新
  - 显式 prefetch 指令
  - 多 scale / tail 策略的分支

因此，`fixed_constK_o3plus` 与 expert 的比较，相当于把**编译器生成的理想微内核**与**专家手写完整内核**放在同一宏观指标上比较。前者在“核心计算密度”上占优并不令人意外，因为它已经被剥离了所有非计算开销。

**更公平的实验设计**应在两个尺度上分别比较：

| 尺度 | Compiler 侧 | Expert 侧 | 关注点 |
|---|---|---|---|
| 微内核（micro-kernel） | `fixed_constK_o3plus` | 从 expert 语料中**手动切分/标注出 micro-kernel 片段** | 计算-访存交错密度、向量化质量 |
| 完整内核（full kernel） | `variable_bound_o3plus` 或带 cleanup 的固定版本 | 完整 KleidiAI / OpenBLAS 函数 | 边界处理开销、prefetch、整体模式分布 |

只有在相同尺度内比较，才能判断“专家代码更优”是否成立。

### 1.2 2-gram 只刻画相邻对，完整流水线需要 3-gram

C3 目前用 2-gram 度量 `ARITH ↔ MEM` 的相邻转换密度。但典型的**双缓冲 / 软件流水**通常表现为三步模式，例如：

```
MEM-LD  ->  ARITH.VEC.FP  ->  MEM-ST
LOAD        COMPUTE          STORE
```

2-gram 只能看到其中两段（`MEM-LD -> ARITH.VEC.FP` 或 `ARITH.VEC.FP -> MEM-ST`），无法区分真正的 load-compute-store 流水线与孤立的相邻转换。3-gram 才能把整条微流水线作为一个统计单位。

此外，3-gram 还能暴露 2-gram 无法看到的**中间态**，例如编译器代码中常见的 `MEM-ST.SCALAR -> MEM-LD.SCALAR -> MEM-LD.SCALAR`（标量栈溢出-重载链），这在 2-gram 里只表现为 `MEM -> MEM`，无法体现其“store 后立即连续 load”的标量化特征。

### 1.3 ARITH-MEM 并非唯一显著的标签组

2-gram 结果里，除 `ARITH ↔ MEM` 外，以下模式同样统计显著，且在不同语料间差异很大：

| 模式 | expert | llvm | apple | 含义 |
|---|---:|---:|---:|---|
| `ARITH -> ARITH` | **0.2973** | 0.1090 | 0.1316 | 计算指令连续 burst |
| `MEM -> MEM` | 0.1261 | **0.3752** | **0.3203** | 访存指令连续 burst（标量 spill/reload 或拷贝） |
| `PREF -> ARITH` / `ARITH -> PREF` | **0.0180 / 0.0175** | 未进前十 | 未进前十 | 专家代码显式使用 prefetch |
| `CMP -> CTRL` | 0.0296 | 低 | 0.0193 | 比较-分支控制流 |

专家代码的 top-1 2-gram 是 `ARITH -> ARITH`，说明其在核心循环内有密集的向量 FP burst；而编译器全量语料的 top-1 是 `MEM -> MEM`，暗示大量标量内存操作。若只看 `ARITH ↔ MEM`，会掩盖“编译器代码被标量内存操作主导”这一关键事实。

## 2. 3-gram 可视化

为直观展示上述局限，我们生成了 10 组 trigram CSV（`--ngram 3`），覆盖 expert / llvm / apple 全量语料，以及若干 O3+ 子语料库，并绘制成以下三幅图。

### 2.1 原始三语料库的 top 粗粒度 2-gram 模式

![further_2gram_patterns](./further_2gram_patterns.png)

- 专家代码的 `ARITH -> ARITH` 密度（0.297）远高于编译器，反映核心循环中向量 FP 的连续执行。
- 编译器（llvm / apple）的 `MEM -> MEM` 密度显著更高，说明其生成代码包含更多连续访存 burst。
- `ARITH -> MEM` 与 `MEM -> ARITH` 在专家中相对均衡，而编译器中二者均较低。

### 2.2 原始三语料库的 top 粗粒度 3-gram 模式

![further_3gram_coarse_patterns](./further_3gram_coarse_patterns.png)

- 专家 top-1 为 `ARITH -> ARITH -> ARITH`（0.208），体现长计算 burst。
- 编译器 top-1 为 `MEM -> MEM -> MEM`（llvm 0.293，apple 0.241），再次印证内存 burst 主导。
- `ARITH -> MEM -> ARITH`（可近似看作 compute-load-compute 骨架）在专家中密度（0.107）是编译器（~0.025）的 4 倍以上。

### 2.3 含 O3+ 子语料库的 top 细粒度 3-gram 模式

![further_3gram_fine_patterns](./further_3gram_fine_patterns.png)

该图把 9 个语料库放在一起，揭示更精细的差异：

- **expert**：`ARITH.VEC.FP -> ARITH.VEC.FP -> ARITH.VEC.FP`（0.155）占绝对主导，随后是 `VFP -> VFP -> MEM-LD.SCALAR`、`LD-S -> VFP -> VFP`、`VFP -> LD-S -> VFP` 等向量-标量 load 交错模式。
- **llvm / apple（全量）**：top 模式以标量内存链为主，例如 `MEM-ST.SCALAR -> MEM-LD.SCALAR -> MEM-LD.SCALAR`（llvm 0.089，apple 0.069）、`MEM-LD.SCALAR -> ARITH.SCALAR.FP -> MEM-ST.SCALAR` 等。这说明全量编译器语料中，标量 spill/store-load 链比向量计算更突出。
- **llvm_fixed_constK_o3plus / apple_fixed_constK_o3plus**：模式结构与 expert 高度相似——top-1 是 `VFP -> VFP -> VFP`，随后是 `LD-S -> VFP -> VFP`、`VFP -> LD-S -> VFP`。这正是它们在 2-gram `ARITH ↔ MEM` 指标上追平/反超专家的原因：在**剥离边界处理后的纯微内核**中，编译器也能生成密集的向量 FP burst 与 load 交错。
- **llvm_variable_o3plus / apple_variable_o3plus**：top 模式完全变成标量整数控制流，例如 `ARITH.SCALAR.INT -> ARITH.SCALAR.INT -> CMP.INT`、`CTRL.DIRECT -> ARITH.SCALAR.INT -> ARITH.SCALAR.INT`。这些不是计算-访存流水线，而是**循环边界检查、索引更新、分支判断**。这解释了为什么 variable-bound 子集的 compute-to-load 密度接近 0：运行时边界未知导致编译器把大部分指令预算花在了控制与标量整数逻辑上，而非向量 FP 微内核。

## 3. 未来可开展的工作

### 3.1 两尺度对比（micro-kernel vs full kernel）

1. 在 expert 语料中**标注 micro-kernel 区间**（可结合函数名、循环结构或人工标注）。
2. 分别对 micro-kernel 区间和完整函数做 n-gram 统计。
3. 将 compiler `fixed_constK_o3plus` 与 expert micro-kernel 对比；将 compiler `variable_o3plus` 与 expert full-kernel 对比。
4. 这样可避免“用理想微内核打败完整内核”的误导。

### 3.2 完整的 load-compute-store 流水线指标

1. 定义 3-gram 流水线模式：
   - `MEM-LD -> ARITH.VEC.FP -> MEM-ST`（load-compute-store）
   - `MEM-LD.VEC -> ARITH.VEC.FP -> MEM-ST.VEC`（向量版本）
   - `ARITH.VEC.FP -> MEM-LD -> ARITH.VEC.FP`（双缓冲交错）
2. 计算这些 3-gram 的密度，并与 2-gram `ARITH ↔ MEM` 结果对照。
3. 区分“真正流水线”与“孤立的相邻转换”。

### 3.3 扩展显著模式集合

除 ARITH-MEM 外，系统分析以下模式族：

- **计算 burst**：`ARITH -> ARITH -> ARITH`（专家优势）
- **访存 burst**：`MEM -> MEM -> MEM`（编译器劣势）
- **标量化代价**：`MEM-ST.SCALAR -> MEM-LD.SCALAR -> ...`（编译器 spill/reload）
- **Prefetch 模式**：`PREF -> MEM-LD`、`PREF -> ARITH`、`ARITH -> PREF -> ARITH`
- **控制流模式**：`CMP -> CTRL -> ARITH`、`CTRL -> CMP -> CTRL`
- **MOVE/SIMD 填充**：`MOVE.SIMD -> MOVE.SIMD -> MOVE.SIMD`

可仿照 `analyze.py` 的 `METRICS` 列表，为每个模式族定义谓词并生成对比表。

### 3.4 控制函数数量与样本失衡

- 当前 expert 语料含 640 个函数，而 `fixed_constK_o3plus` 仅约 6 个函数。
- 未来可：
  - 对编译器生成更多 fixed_constK / fixed_varK / variable_bound 变体，扩大小样本。
  - 或按函数级别聚合后做 bootstrap / 置信区间，避免单个函数主导子语料。

### 3.5 结合性能数据

转换密度高不等于性能高。后续若有机会，应把 n-gram 模式与以下指标关联：

- 实际 GEMM 吞吐（GFLOP/s）
- 寄存器压力与 spill 次数
- load-to-use 延迟
- L1D / L2 cache miss 率

只有在“模式密度”与“性能”之间建立关联，才能判断这些语言学指标是否具有工程意义。

## 4. 生成可视化用到的命令

3-gram CSV 通过项目 CLI 导出，示例：

```bash
mkdir -p Exp1/data/further_work/ngrams

# expert
python -m tools.query.cli annoted_corpus/expert_tagged.json \
    --ngram 3 --ngram-field fine_tag --ngram-top 50 \
    -o Exp1/data/further_work/ngrams/expert_fine_trigrams.csv
python -m tools.query.cli annoted_corpus/expert_tagged.json \
    --ngram 3 --ngram-field coarse_tag --ngram-top 50 \
    -o Exp1/data/further_work/ngrams/expert_coarse_trigrams.csv

# llvm / apple 同理
# 子语料库使用 Exp1/data/subcorpora/ 中生成的 json
```

绘图脚本：

```bash
python Exp1/plot_further_ngrams.py
```

输出：

- `Exp1/data/further_work/further_2gram_patterns.png`
- `Exp1/data/further_work/further_3gram_coarse_patterns.png`
- `Exp1/data/further_work/further_3gram_fine_patterns.png`

## 5. 小结

现有实验作为一个 demo 已经表明：

1. 在**宏观全量语料**上，expert 的 compute-to-load 转换密度高于编译器。
2. 一旦控制循环边界并只取 O3+，编译器微内核可以追平甚至反超 expert。
3. 但“反超”很大程度上是**尺度不匹配**造成的：编译器子集是理想微内核，expert 是完整 BLAS 内核。
4. 2-gram 指标过于局部，完整的 load-compute-store 流水线需要 3-gram。
5. ARITH-MEM 之外，`ARITH -> ARITH` burst、`MEM -> MEM` burst、prefetch、标量控制流等模式同样统计显著，且在不同语料间差异明显。

下一步应通过**两尺度对比**、**3-gram 流水线指标**和**扩展模式族分析**，把初步 demo 提升为更有说服力的结论。

---

**注意**：Exp1 已冻结。上述改进方向将在新的实验目录（如 `Exp2/`）中实施，不会修改本文件或 `Exp1/` 下的脚本与数据。冻结状态与复现信息见 [`ARCHIVE.md`](./ARCHIVE.md)。
