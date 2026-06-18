# ArmAsmCorpus

AArch64 汇编语料库多粒度标注工具集。将 `llvm-objdump -d` 输出解析为结构化指令流，并打上层级化的功能标签（POS tags），支持粗粒度密度分析与细粒度向量化模式挖掘。

## 功能

- **汇编解析** (`tools/mark/asm_parser.py`)：解析 `llvm-objdump -d` 输出，提取指令、label、函数边界。
- **标签体系** (`tools/tag_taxonomy.py`)：基于 YAML 配置的多层级 AArch64 标签树，支持 `ARITH.VEC.FP`、`MEM.LD.SCALAR` 等细粒度标签。
- **语料标注** (`tools/mark/`)：将原始指令映射为标签，对歧义指令（如 `fmla`/`add`）根据操作数寄存器动态消解为向量/标量。
- **语料查询** (`tools/query/`)：对已标注语料做统计、筛选、排序、KWIC、N-Gram、Keywords、丰富度（Richness）和离散度（Dispersion）分析。
- **持久化** (`tools/corpus_io.py`)：支持导出为 JSON / JSONL / CSV。

## 安装

```bash
pip install pyyaml pytest
```

如需使用 `--keywords-plot` 绘图功能，额外安装：

```bash
pip install matplotlib
```

## 快速开始

### 0. 得到raw corpus（`.dis.s`）

见scripts中的py脚本。

TODO：暂时没有提供更友好的配置文件，只能手动修改。


### 1. 标注语料库

查看语料库统计摘要：

```bash
python -m tools.mark.cli corpus/expert/ --summary
python -m tools.mark.cli corpus/compiler/ --summary
```

查看函数级标签序列：

```bash
python -m tools.mark.cli corpus/expert/ --show-tags
```

导出为 JSON：

```bash
python -m tools.mark.cli corpus/expert/ -o expert_tagged.json
```

导出为 CSV：

```bash
python -m tools.mark.cli corpus/compiler/ -f csv -o compiler_tagged.csv
```

### 2. 查询已标注语料库

加载已导出的 JSON，打印摘要：

```bash
python -m tools.query.cli expert_tagged.json --summary
```

按谓词筛选函数：

```bash
python -m tools.query.cli expert_tagged.json --filter "arith_vec_ratio > 0.5"
```

按指标排序：

```bash
python -m tools.query.cli compiler_tagged.json --top-k arith_density --limit 10
```

标量/向量分布：

```bash
python -m tools.query.cli expert_tagged.json --vector-ratio
```

KWIC（关键词上下文）：

```bash
python -m tools.query.cli expert_tagged.json --kwic "ARITH.VEC.FP" --kwic-window 3
python -m tools.query.cli expert_tagged.json --kwic "fmla" --kwic-field opcode --kwic-window 2
```

N-Gram：

```bash
# 终端输出
python -m tools.query.cli expert_tagged.json --ngram 3 --ngram-top 20
python -m tools.query.cli expert_tagged.json --ngram 2 --ngram-field opcode --ngram-top 10

# 导出为 CSV
python -m tools.query.cli expert_tagged.json --ngram 3 --ngram-top 20 -o ngrams.csv
```

Keywords（关键词 / 长尾分析）：

```bash
# 终端表格输出
python -m tools.query.cli expert_tagged.json --keywords --keywords-top 15

# 导出 tag 分布 CSV
python -m tools.query.cli expert_tagged.json --keywords --keywords-output tags.csv --keywords-format csv

# 绘制 coarse / second-level / fine tag 长尾分布图（1x3 子图，纵轴为归一化频率的 rank-count）
python -m tools.query.cli expert_tagged.json --keywords --keywords-plot tags.png

# 两库关键性对比（LLR）
python -m tools.query.cli expert_tagged.json --keywords --keywords-vs compiler_tagged.json --keywords-top 15
```

丰富度（Richness / TTR）分析：

```bash
# 默认生成 richness.csv 与 conditional_entropy.csv
python -m tools.query.cli expert_tagged.json --richness

# 指定输出目录或 CSV 前缀
python -m tools.query.cli expert_tagged.json --richness -o results/

# 自定义 TTR 字段与 MSTTR 窗口
python -m tools.query.cli expert_tagged.json \
    --richness \
    --richness-fields opcode,fine_tag \
    --richness-msttr-window 50 \
    -o out.csv
```

离散度（Dispersion：R、Juilland's D、DP、ARF）分析：

```bash
# 默认按 fine_tag 计算，生成 dispersion.csv
python -m tools.query.cli expert_tagged.json --dispersion

# 按 opcode 计算离散度
python -m tools.query.cli expert_tagged.json --dispersion --dispersion-field opcode -o results/
```

## 项目结构

```
ArmAsmCorpus/
├── corpus/
│   ├── expert/             # 手写汇编语料库
│   └── compiler/           # 编译器生成汇编语料库
├── scripts/                # 语料抽取脚本
├── tools/
│   ├── data/
│   │   └── ARMv8.yaml      # 标签体系与操作码映射配置
│   ├── tag_taxonomy.py     # 标签抽象与查询（共享核心）
│   ├── corpus_io.py        # 导入/导出（共享核心）
│   ├── mark/               # 标注工具包
│   │   ├── asm_parser.py   # 汇编解析
│   │   ├── marking.py      # 标注引擎
│   │   └── cli.py          # 标注 CLI 入口
│   └── query/              # 查询工具包
│       ├── query.py        # 查询分析
│       ├── kwic.py         # KWIC 查询
│       ├── ngram.py        # N-Gram 查询
│       ├── keywords.py     # Keywords 分析
│       ├── richness.py     # 丰富度分析（TTR / MSTTR / 条件熵）
│       ├── dispersion.py   # 离散度分析（R / Juilland's D / DP / ARF）
│       ├── plotting.py     # 长尾分布绘图
│       └── cli.py          # 查询 CLI 入口
└── tests/                  # 单元测试
```

## 测试

```bash
python -m pytest tests/ -v
```

## 标签层级示例

```
ARITH
├── ARITH.VEC
│   ├── ARITH.VEC.FP
│   ├── ARITH.VEC.INT
│   ├── ARITH.VEC.PERMUTE
│   └── ARITH.VEC.SVE
└── ARITH.SCALAR
    ├── ARITH.SCALAR.FP
    └── ARITH.SCALAR.INT
```

## 端到端数据流

```
.dis.s 文件
    │
    ▼
tools/mark/asm_parser.py
    │
    ▼
(List[Instruction], labels)
    │
    ▼
tools/mark/marking.py
    │
    ▼
{filename: {func_name: [MarkedInstruction]}}
    │
    ▼
tools/corpus_io.py ──▶ JSON / JSONL / CSV
    │
    ▼
tools/query/{query,kwic,ngram,keywords,richness,dispersion,plotting}.py ──▶ 统计 / 筛选 / 排序 / KWIC / N-Gram / Keywords / 丰富度 / 离散度 / 绘图
```
