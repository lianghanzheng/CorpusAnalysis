# ArmAsmCorpus

AArch64 汇编语料库多粒度标注工具集。将 `llvm-objdump -d` 输出解析为结构化指令流，并打上层级化的功能标签（POS tags），支持粗粒度密度分析与细粒度向量化模式挖掘。

## 功能

- **汇编解析** (`tools/asm_parser.py`)：解析 `llvm-objdump -d` 输出，提取指令、label、函数边界。
- **标签体系** (`tools/tag_taxonomy.py`)：基于 YAML 配置的多层级 AArch64 标签树，支持 `ARITH.VEC.FP`、`MEM-LD.SCALAR` 等细粒度标签。
- **语料标注** (`tools/corpus_marking.py`)：将原始指令映射为标签，对歧义指令（如 `fmla`/`add`）根据操作数寄存器动态消解为向量/标量。
- **持久化** (`tools/corpus_io.py`)：支持导出为 JSON / JSONL / CSV。
- **命令行** (`tools/cli.py`)：端到端标注并输出摘要或导出文件。

## 安装

```bash
pip install pyyaml pytest
```

## 快速开始

查看语料库统计摘要：

```bash
python -m tools.cli corpus/expert/ --summary
python -m tools.cli corpus/compiler/ --summary
```

查看函数级标签序列：

```bash
python -m tools.cli corpus/expert/ --show-tags
```

导出为 JSON：

```bash
python -m tools.cli corpus/expert/ -o expert_tagged.json
```

导出为 CSV：

```bash
python -m tools.cli corpus/compiler/ -f csv -o compiler_tagged.csv
```

## 项目结构

```
ArmAsmCorpus/
├── corpus/
│   ├── expert/           # 手写汇编语料库
│   └── compiler/         # 编译器生成汇编语料库
├── data/
│   └── ARMv8.yaml        # 标签体系与操作码映射配置
├── tools/
│   ├── tag_taxonomy.py   # 标签抽象与查询
│   ├── asm_parser.py     # 汇编解析
│   ├── corpus_marking.py # 语料标注
│   ├── corpus_query.py   # 查询分析（框架）
│   ├── corpus_io.py      # 导入/导出
│   └── cli.py            # 命令行入口
└── tests/                # 单元测试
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

## 数据流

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
tools/corpus_marking.py
    │
    ▼
{filename: {func_name: [MarkedInstruction]}}
    │
    ▼
tools/corpus_io.py ──▶ JSON / JSONL / CSV
```
