#!/usr/bin/env python3
"""
tools/query/richness.py
=======================
丰富度 / 词汇多样性指标。

包括 Type-Token Ratio（TTR）、Mean Segmental TTR（MSTTR）
以及 tag 内部 opcode 分布的条件熵 H(opcode | tag)。
"""

import math
from collections import Counter
from typing import Dict, List, Tuple

from ..mark.marking import MarkedInstruction
from ..tag_taxonomy import second_level_tag


_VALID_FIELDS = {"fine_tag", "coarse_tag", "second_level", "opcode"}


def _validate_field(field: str) -> None:
    if field not in _VALID_FIELDS:
        raise ValueError(f"Invalid field: {field!r}. Valid: {_VALID_FIELDS}")


def _get_token(mi: MarkedInstruction, field: str) -> str:
    """从 MarkedInstruction 中提取指定 field 的 token。"""
    if field == "second_level":
        return second_level_tag(mi.fine_tag)
    return getattr(mi, field)


def _iter_segments(corpus_data: Dict[str, Dict]):
    """遍历语料库，逐个产出 (filename, function_name, instruction_sequence)。"""
    for filename, file_data in corpus_data.items():
        for func_name, seq in file_data.get("functions", {}).items():
            yield filename, func_name, seq


def type_token_ratio(tokens: List[str]) -> float:
    """计算 Type-Token Ratio。

    TTR = unique types / total tokens
    """
    if not tokens:
        return 0.0
    return len(set(tokens)) / len(tokens)


def mean_segmental_ttr(tokens: List[str], window_size: int = 100) -> float:
    """计算 Mean Segmental Type-Token Ratio（MSTTR）。

    将 token 序列切分为等长窗口，分别计算每个窗口的 TTR 后取平均。
    窗口默认大小为 100。
    """
    if not tokens:
        return 0.0
    if window_size <= 0:
        raise ValueError("window_size must be positive")

    ratios = []
    for i in range(0, len(tokens), window_size):
        window = tokens[i : i + window_size]
        ratios.append(len(set(window)) / len(window))
    return sum(ratios) / len(ratios)


def richness_metrics(
    corpus_data: Dict[str, Dict],
    fields: Tuple[str, ...] = ("opcode", "fine_tag", "second_level", "coarse_tag"),
    msttr_window: int = 100,
) -> List[Dict[str, float]]:
    """为每个 symbol 段计算丰富度指标。

    返回每行包含：
      - file, function, tokens（段长度）
      - 每个 field 的 type 数量与 TTR（列名如 opcode_ttr、fine_tag_ttr）
      - 基于 opcode 的 MSTTR
    """
    for field in fields:
        _validate_field(field)

    rows: List[Dict[str, float]] = []
    for filename, func_name, seq in _iter_segments(corpus_data):
        n = len(seq)
        if n == 0:
            continue

        row: Dict[str, float] = {
            "file": filename,
            "function": func_name,
            "tokens": n,
        }
        for field in fields:
            tokens = [_get_token(mi, field) for mi in seq]
            row[f"{field}_types"] = len(set(tokens))
            row[f"{field}_ttr"] = round(type_token_ratio(tokens), 6)

        opcode_tokens = [_get_token(mi, "opcode") for mi in seq]
        row["msttr_window"] = msttr_window
        row["msttr"] = round(mean_segmental_ttr(opcode_tokens, msttr_window), 6)
        rows.append(row)

    return rows


def conditional_entropy_by_tag(
    corpus_data: Dict[str, Dict],
    tag_field: str = "fine_tag",
    token_field: str = "opcode",
) -> List[Dict[str, float]]:
    """计算在给定 tag 条件下 token 分布的条件熵 H(token | tag)。

    例如 tag_field='fine_tag'、token_field='opcode' 时，返回每个 fine tag
    内部 opcode 分布的 Shannon 熵（单位：bits）。熵越大，说明该 tag 下具体
    指令越丰富。
    """
    _validate_field(tag_field)
    _validate_field(token_field)

    tag_counts: Counter = Counter()
    joint: Dict[str, Counter] = {}

    for _, _, seq in _iter_segments(corpus_data):
        for mi in seq:
            tag = _get_token(mi, tag_field)
            token = _get_token(mi, token_field)
            tag_counts[tag] += 1
            joint.setdefault(tag, Counter())[token] += 1

    rows: List[Dict[str, float]] = []
    for tag, total in sorted(tag_counts.items(), key=lambda x: x[1], reverse=True):
        if total == 0:
            continue
        entropy = 0.0
        for count in joint[tag].values():
            p = count / total
            entropy -= p * math.log2(p)
        rows.append(
            {
                "tag": tag,
                "tokens": total,
                "types": len(joint[tag]),
                "conditional_entropy": round(entropy, 6),
            }
        )

    rows.sort(key=lambda r: r["conditional_entropy"], reverse=True)
    return rows
