#!/usr/bin/env python3
"""
tools/query/kwic.py
===================
Key Word in Context (KWIC) 查询。

在 symbol 段（函数）内部以指令为中心滑动窗口，返回目标 tag/op code 的上下文。
"""

import re
from dataclasses import dataclass
from typing import Callable, Dict, List, Optional

from ..mark.marking import MarkedInstruction


@dataclass(slots=True)
class KWICMatch:
    """一次 KWIC 匹配结果。"""

    file: str
    func: str
    index: int
    target: MarkedInstruction
    left: List[MarkedInstruction]
    right: List[MarkedInstruction]


_VALID_FIELDS = {"fine_tag", "coarse_tag", "opcode", "operands"}


def _build_matcher(query: str, field: str, regex: bool = False) -> Callable[[MarkedInstruction], bool]:
    """根据查询字符串、字段与是否正则，构建匹配函数。"""
    if field not in _VALID_FIELDS:
        raise ValueError(f"Invalid field: {field!r}. Valid: {_VALID_FIELDS}")

    if regex:
        pattern = re.compile(query)
        return lambda mi: pattern.search(getattr(mi, field)) is not None
    return lambda mi: getattr(mi, field) == query


def kwic(
    corpus_data: Dict[str, Dict],
    query: str,
    field: str = "fine_tag",
    window: int = 3,
    regex: bool = False,
    max_results: Optional[int] = None,
) -> List[KWICMatch]:
    """在语料库中搜索目标，返回带上下文的匹配列表。

    Parameters
    ----------
    corpus_data
        由 corpus_io.load_json 或 mark_corpus 生成的语料库。
    query
        检索词。当 regex=False 时做精确匹配；regex=True 时用 re.search 匹配。
    field
        检索字段：fine_tag（默认）、coarse_tag、opcode、operands。
    window
        左右各取多少条指令作为上下文。
    regex
        是否使用正则匹配。
    max_results
        最多返回多少条结果，None 表示不限制。

    Returns
    -------
    list[KWICMatch]
        按文件、函数、位置排序的匹配结果。
    """
    matcher = _build_matcher(query, field, regex)
    results: List[KWICMatch] = []

    for filename, file_data in corpus_data.items():
        functions = file_data.get("functions", {})
        for func_name, seq in functions.items():
            for i, inst in enumerate(seq):
                if not matcher(inst):
                    continue
                left = seq[max(0, i - window) : i]
                right = seq[i + 1 : i + 1 + window]
                results.append(
                    KWICMatch(
                        file=filename,
                        func=func_name,
                        index=i,
                        target=inst,
                        left=left,
                        right=right,
                    )
                )
                if max_results is not None and len(results) >= max_results:
                    return results
    return results


def format_kwic_match(match: KWICMatch, tag_field: str = "fine_tag") -> str:
    """将 KWICMatch 格式化为易读的单行字符串。

    示例输出：
        file.dis.s :: _foo @ 0x1044 | MEM-LD.SCALAR ldr | ARITH.SCALAR.INT add CTRL.INDIRECT ret
    """
    left_tags = [getattr(mi, tag_field) for mi in match.left]
    right_tags = [getattr(mi, tag_field) for mi in match.right]
    target_tag = getattr(match.target, tag_field)
    addr = f"0x{match.target.addr:x}"
    context = " ".join(left_tags + [f"| {target_tag} {match.target.opcode} |"] + right_tags)
    return f"{match.file} :: {match.func} @ {addr} | {context}"
