#!/usr/bin/env python3
"""
tools/mark/marking.py
=====================
语料库标注引擎（建库）。

职责：调用 asm_parser 获取原始指令流，应用 tag_taxonomy 进行多粒度标注，
      生成结构化的 MarkedCorpus。

依赖：tools.tag_taxonomy（标签体系）、tools.asm_parser（原始解析）
"""

from dataclasses import dataclass
from pathlib import Path
from typing import Dict, List

from .asm_parser import (
    Instruction,
    infer_vector_vs_scalar,
    parse_disassembly,
    get_function_boundaries,
)
from ..tag_taxonomy import FINE_MAP, coarse_tag


@dataclass(slots=True)
class MarkedInstruction:
    """已标注的单条指令。"""

    addr: int
    opcode: str
    fine_tag: str
    coarse_tag: str
    operands: str


# ============================================================
# 单指令标注
# ============================================================

def disambiguate_by_operands(opcode: str, base_tag: str, operands: str) -> str:
    """对 FINE_MAP 中标记为父标签的歧义指令进行运行时细化。

    细化规则：
      - ARITH 浮点指令（以 'f' 开头）：
          含 vN/zN/pN 寄存器 -> ARITH.VEC.FP
          否则              -> ARITH.SCALAR.FP
      - ARITH 整数指令（add/sub/mul/madd/msub）：
          含 vN/zN/pN 寄存器 -> ARITH.VEC.INT
          否则              -> ARITH.SCALAR.INT
      - LOGIC 指令（and/orr/eor/bic）：
          含 vN/zN/pN 寄存器 -> LOGIC.VEC
          否则              -> LOGIC.SCALAR
      - 其他明确标签：原样返回
    """
    if base_tag not in ("ARITH", "LOGIC"):
        return base_tag

    is_vec = infer_vector_vs_scalar(opcode, operands)

    if base_tag == "ARITH":
        # 以 'f' 开头的操作码（fmla/fadd/fmov/fcmp 等）归为浮点
        if opcode.lower().startswith("f"):
            return "ARITH.VEC.FP" if is_vec else "ARITH.SCALAR.FP"
        return "ARITH.VEC.INT" if is_vec else "ARITH.SCALAR.INT"

    # base_tag == "LOGIC"
    return "LOGIC.VEC" if is_vec else "LOGIC.SCALAR"


def mark_instruction(inst: Instruction) -> MarkedInstruction:
    """对单条指令应用 FINE_MAP 和歧义消解，生成 MarkedInstruction。"""
    base_tag = FINE_MAP.get(inst.opcode, "UNK")
    fine_tag = disambiguate_by_operands(inst.opcode, base_tag, inst.operands)
    return MarkedInstruction(
        addr=inst.addr,
        opcode=inst.opcode,
        fine_tag=fine_tag,
        coarse_tag=coarse_tag(fine_tag),
        operands=inst.operands,
    )


def mark_instructions(instructions: List[Instruction]) -> List[MarkedInstruction]:
    """批量标注指令列表。"""
    return [mark_instruction(inst) for inst in instructions]


# ============================================================
# 文件级与语料库级标注
# ============================================================

def mark_file(filepath: Path) -> Dict[str, List[MarkedInstruction]]:
    """对单个 .dis.s 文件进行完整标注，返回 {func_name: [MarkedInstruction, ...]}。

    无函数 label 时返回空字典（调用方可选择将整文件作为 "<unknown>" 处理）。
    """
    filepath = Path(filepath)
    instructions, labels = parse_disassembly(str(filepath))
    marked = mark_instructions(instructions)
    boundaries = get_function_boundaries(instructions, labels)

    functions: Dict[str, List[MarkedInstruction]] = {}
    for name, start, end in boundaries:
        subseq = [mi for mi in marked if start <= mi.addr < end]
        if subseq:
            functions[name] = subseq
    return functions


def mark_corpus(corpus_dir: Path) -> Dict[str, Dict]:
    """批量标注整个语料库。

    Returns
    -------
    dict[filename, {"functions": {func_name: [...]}, "labels": {addr: label}}]
    """
    corpus_dir = Path(corpus_dir)
    result: Dict[str, Dict] = {}

    for filepath in sorted(corpus_dir.glob("*.dis.s")):
        instructions, labels = parse_disassembly(str(filepath))
        marked = mark_instructions(instructions)
        boundaries = get_function_boundaries(instructions, labels)

        functions: Dict[str, List[MarkedInstruction]] = {}
        for name, start, end in boundaries:
            subseq = [mi for mi in marked if start <= mi.addr < end]
            if subseq:
                functions[name] = subseq

        result[filepath.name] = {
            "functions": functions,
            "labels": labels,
        }
    return result
