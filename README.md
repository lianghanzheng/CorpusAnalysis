# ArmAsmCorpus

AArch64 汇编语料库多粒度标注工具集。将 `llvm-objdump -d` 输出解析为结构化指令流，并打上层级化的功能标签（POS tags），支持粗粒度密度分析与细粒度向量化模式挖掘。

## 功能

- **汇编解析** (`tools/asm_parser.py`)：解析 `llvm-objdump -d` 输出，提取指令、label、函数边界。
- **标签体系** (`tools/tag_taxonomy.py`)：基于 YAML 配置的多层级 AArch64 标签树，支持 `ARITH.VEC.FP`、`MEM-LD.SCALAR` 等细粒度标签。
- **语料标注** (`tools/mark/`)：将原始指令映射为标签，对歧义指令（如 `fmla`/`add`）根据操作数寄存器动态消解为向量/标量。
- **语料查询** (`tools/query/`)：对已标注语料做统计、筛选、排序和标量/向量分布分析。
- **持久化** (`tools/corpus_io.py`)：支持导出为 JSON / JSONL / CSV。

## 安装

```bash
pip install pyyaml pytest
```

## 快速开始

### 0. 得到raw corpus（`.dis.s`）

见scripts中的py脚本。

TODO：暂时没有提供更友好的配置文件，只能手动修改。


### 1. 标注语料库

查看语料库统计摘要：

```bash
python -m tools.mark.cli corpus/expert/  -o  --summary
python -m tools.mark.cli corpus/compiler/llvm-clang -o  --summary
```

查看函数级标签序列：

```bash
python -m tools.mark.cli corpus/expert/ --show-tags
```

导出为 JSON：

```bash
python -m tools.mark.cli corpus/expert/ -o annoted_corpus/expert_tagged.json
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

## 项目结构

```
ArmAsmCorpus/
├── corpus/
│   ├── expert/             # 手写汇编语料库
│   └── compiler/           # 编译器生成汇编语料库
├── data/
│   └── ARMv8.yaml          # 标签体系与操作码映射配置
├── tools/
│   ├── tag_taxonomy.py     # 标签抽象与查询（共享核心）
│   ├── corpus_io.py        # 导入/导出（共享核心）
│   ├── mark/               # 标注工具包
│   │   ├── asm_parser.py   # 汇编解析
│   │   ├── marking.py      # 标注引擎
│   │   └── cli.py          # 标注 CLI 入口
│   └── query/              # 查询工具包
│       ├── query.py        # 查询分析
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
tools/asm_parser.py
    │
    ▼
(List[Instruction], labels)
    │
    ▼
tools/mark/mark marking.py
    │
    ▼
{filename: {func_name: [MarkedInstruction]}}
    │
    ▼
tools/corpus_io.py ──▶ JSON / JSONL / CSV
    │
    ▼
tools/query/query.py ──▶ 统计 / 筛选 / 排序
```
