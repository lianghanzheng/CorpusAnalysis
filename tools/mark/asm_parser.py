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

    def registers(self) -> list[str]:
        """从操作数字符串中提取所有寄存器引用。"""
        return extract_registers(self.operands)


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
    # Note: objdump does NOT put a colon after the address in label lines.
    re_label = re.compile(r'^\s*([0-9a-f]+)\s+<([^>]+)>')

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
# 操作数解析与歧义消解
# ============================================================

# 匹配 AArch64 寄存器引用：
#   xN/wN/xzr/wzr/sp  (标量整数)
#   sN/dN/hN/bN/qN    (标量浮点)
#   vN.layout           (NEON 向量，如 v0.4s)
#   zN.layout           (SVE 向量，如 z0.s)
#   pN/m 或 pN/z       (SVE predicate)
_REG_RE = re.compile(
    r'\b([xw]\d+|[xw]zr|sp|[sdhbq]\d+|[vz]\d+(?:\.[0-9a-z]+)?|p\d+(?:/[mz])?)\b',
    re.IGNORECASE,
)

# 向量寄存器前缀：v (NEON), z (SVE), p (SVE predicate)
_VEC_REG_RE = re.compile(r'^[vzp]\d+', re.IGNORECASE)


def extract_registers(operand_str: str) -> list[str]:
    """从操作数字符串中提取所有寄存器引用。"""
    return _REG_RE.findall(operand_str)


def parse_operands(operand_str: str) -> list[str]:
    """按逗号拆分操作数字符串，去除首尾空格。

    注意：此函数不做结构化解析，方括号内的内存寻址模式会被简单切开。
    如需提取寄存器语义，请使用 extract_registers()。
    """
    if not operand_str:
        return []
    return [op.strip() for op in operand_str.split(',') if op.strip()]


def infer_vector_vs_scalar(opcode: str, operands: str) -> bool:
    """根据操作数中的寄存器前缀推断是否为向量指令。

    规则：只要操作数中出现 vN (NEON)、zN (SVE) 或 pN (SVE predicate)，
    即判定为向量指令；否则返回 False（保守视为标量）。

    Returns
    -------
    bool
        True  if any operand register is vN / zN / pN.
        False if only scalar registers (xN/wN/sN/dN/etc.) or no registers.
    """
    regs = extract_registers(operands)
    return any(_VEC_REG_RE.match(r) for r in regs)
