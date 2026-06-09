#!/usr/bin/env python3
"""
设计：将 llvm-objdump -d 输出解析为结构化指令流与符号映射。
"""

import re
from dataclasses import dataclass
from typing import Dict, List, Optional, Tuple


@dataclass(slots=True)
class Instruction:
    """单条汇编指令的结构化表示。"""

    addr: int
    opcode: str          # 归一化后的 mnemonic（已去掉 .s/.d 等后缀）
    operands: str        # 操作数字符串
    raw: str             # 原始行文本


def parse_disassembly(filepath: str) -> Tuple[List[Instruction], Dict[int, str]]:
    """Parse llvm-objdump -d output.

    Returns
    -------
    instructions : list[Instruction]
    labels : dict[int, str]
        {address -> label_name}. Labels are kept out of the instruction list.
    """
    instructions: List[Instruction] = []
    labels: Dict[int, str] = {}

    # Label line:  0000000000001040 <_function_name>:
    re_label = re.compile(r'^\s*([0-9a-f]+):\s+<([^>]+)>')

    # Instruction line:  1040: d503201f  nop
    re_inst = re.compile(r'^\s*([0-9a-f]+):\s+[0-9a-f]+\s+(\S+)\s*(.*)')

    with open(filepath, encoding="utf-8") as f:
        for line in f:
            # 1) Try label first so that symbol lines like
            #    '0000000000001040 <foo>:' are not swallowed by re_inst.
            m_label = re_label.match(line)
            if m_label:
                addr = int(m_label.group(1), 16)
                label_name = m_label.group(2).strip()
                labels[addr] = label_name
                continue

            # 2) Normal instruction line
            m_inst = re_inst.match(line)
            if m_inst:
                addr = int(m_inst.group(1), 16)
                op = m_inst.group(2).split('.')[0]   # strip .s/.d qualifier
                rest = m_inst.group(3).strip()
                instructions.append(Instruction(addr, op, rest, line.strip()))

    return instructions, labels


def get_function_boundaries(
    instructions: List[Instruction],
    labels: Dict[int, str],
) -> List[Tuple[str, int, int]]:
    """Use pure labels (no +offset) to carve out function address ranges.

    Returns
    -------
    list[(func_name, start_addr, end_addr)]
        end_addr is exclusive (start of next function or max_addr + 1).
    """
    entry_items = sorted(
        (addr, name) for addr, name in labels.items() if '+' not in name
    )
    if not entry_items:
        return []

    instr_addrs = [inst.addr for inst in instructions]
    if not instr_addrs:
        return []

    max_addr = max(instr_addrs)
    boundaries = []
    for i, (addr, name) in enumerate(entry_items):
        end = entry_items[i + 1][0] if i + 1 < len(entry_items) else max_addr + 1
        boundaries.append((name, addr, end))
    return boundaries


# ============================================================
# 框架函数声明（未实现，仅描述功能）
# ============================================================

# def parse_operands(operand_str: str) -> list[str]:
#     """将操作数字符串解析为寄存器/立即数列表，供歧义消解使用。"""

# def infer_vector_vs_scalar(opcode: str, operands: list[str]) -> bool:
#     """根据操作数中的寄存器前缀（vN/zN vs xN/wN/sN/dN）判断是否为向量指令。"""
