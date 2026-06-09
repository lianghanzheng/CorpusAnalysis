#!/usr/bin/env python3
"""
corpus_marking.py
=================
语料库标注引擎（建库）。

职责：调用 asm_parser 获取原始指令流，应用 tag_taxonomy 进行多粒度标注，
      生成结构化的 MarkedCorpus。

依赖：tag_taxonomy（标签体系）、asm_parser（原始解析）
"""

from dataclasses import dataclass
from pathlib import Path
from typing import Dict, List, Optional

# 未来导入（当前仅声明）
# from tag_taxonomy import TAXONOMY, FINE_MAP, coarse_tag
# from asm_parser import parse_disassembly, Instruction, get_function_boundaries


@dataclass(slots=True)
class MarkedInstruction:
    """已标注的单条指令。"""

    addr: int
    opcode: str
    fine_tag: str
    coarse_tag: str
    operands: str


# ============================================================
# 框架函数声明（未实现，仅描述功能）
# ============================================================

# def disambiguate_by_operands(opcode: str, operands: str) -> str:
#     """
#     对共享 mnemonic 的指令（fmla/add/sub/and/orr/eor/bic/fcmp/fmov），
#     根据操作数中的寄存器前缀判定标量或向量 subtype。
#
#     寄存器前缀语义：
#         xN / wN  -> 标量整数
#         sN / dN  -> 标量浮点
#         vN       -> NEON 向量
#         zN       -> SVE 向量
#         pN       -> SVE predicate
#     """

# def mark_instruction(inst: Instruction) -> MarkedInstruction:
#     """对单条指令应用 FINE_MAP 和歧义消解，生成 MarkedInstruction。"""

# def mark_file(filepath: Path) -> dict[str, list[MarkedInstruction]]:
#     """
#     对单个 .dis.s 文件进行完整标注：
#       1. 调用 parse_disassembly() 获取指令流与 label 映射；
#       2. 按函数边界切片；
#       3. 对每条指令应用 mark_instruction()；
#       4. 返回 {func_name: [MarkedInstruction, ...]}。
#     """

# def mark_corpus(corpus_dir: Path) -> dict[str, dict]:
#     """
#     批量标注整个语料库。
#     返回 {filename: {"functions": {...}, "labels": {...}}}。
#     """
