#!/usr/bin/env python3
"""
tools/query/dispersion.py
=========================
离散度指标。

对每个 token（tag 或 opcode）计算其在 symbol 段间的分布均匀程度：
- R（Range）：出现的段比例
- Juilland's D：基于比例的离散系数
- DP（Deviation of Proportions）：Gries 的 DP
- ARF（Average Reduced Frequency）：平均折减频率
"""

import math
from collections import Counter
from typing import Dict, List

from .richness import _get_token, _iter_segments


_VALID_FIELDS = {"fine_tag", "coarse_tag", "second_level", "opcode"}


def _validate_field(field: str) -> None:
    if field not in _VALID_FIELDS:
        raise ValueError(f"Invalid field: {field!r}. Valid: {_VALID_FIELDS}")


def _segment_counters(corpus_data: Dict[str, Dict], field: str) -> List[Counter]:
    """返回每个 symbol 段中 token 出现次数的 Counter 列表（空段保留）。"""
    counters: List[Counter] = []
    for _, _, seq in _iter_segments(corpus_data):
        counters.append(Counter(_get_token(mi, field) for mi in seq))
    return counters


def _token_dispersion(
    freqs: List[int],
    token: str,
) -> Dict[str, float]:
    """给定一个 token 在各区间的频数，计算全部离散度指标。"""
    n = len(freqs)
    total = sum(freqs)
    if n == 0 or total == 0:
        raise ValueError("Cannot compute dispersion with zero segments or zero frequency")

    range_count = sum(1 for f in freqs if f > 0)
    proportions = [f / total for f in freqs]
    expected = 1.0 / n

    # Juilland's D: 1 - s / s_max，s 为比例的标准差
    variance = sum((p - expected) ** 2 for p in proportions) / n
    std = math.sqrt(variance)
    max_std = math.sqrt((n - 1) / (n * n))
    juilland_d = 1.0 - (std / max_std) if max_std > 0 else 1.0

    # DP: 观测比例与均匀比例绝对差之和的一半
    dp = 0.5 * sum(abs(p - expected) for p in proportions)

    # ARF: 频数升序后，按排名折减再取平均
    sorted_freqs = sorted(freqs)
    arf = sum(sorted_freqs[i] / (i + 1) for i in range(n)) / n

    return {
        "token": token,
        "total_freq": total,
        "range_count": range_count,
        "range_ratio": round(range_count / n, 6),
        "juillands_d": round(juilland_d, 6),
        "dp": round(dp, 6),
        "arf": round(arf, 6),
    }


def dispersion_metrics(
    corpus_data: Dict[str, Dict],
    field: str = "fine_tag",
) -> List[Dict[str, float]]:
    """返回每个 token 的离散度指标表。

    字段说明：
      - token: tag 或 opcode 名称
      - total_freq: 总频次
      - range_count: 出现过的 symbol 段数量
      - range_ratio: 出现过的段占总段比例（R）
      - juillands_d: 越接近 1 分布越均匀
      - dp: 越接近 0 分布越均匀
      - arf: 平均折减频率
    """
    _validate_field(field)
    counters = _segment_counters(corpus_data, field)
    if not counters:
        return []

    vocab = set()
    for counter in counters:
        vocab.update(counter.keys())

    rows: List[Dict[str, float]] = []
    for token in vocab:
        freqs = [counter.get(token, 0) for counter in counters]
        rows.append(_token_dispersion(freqs, token))

    # 默认按 total_freq 降序，便于查看高频项的离散度
    rows.sort(key=lambda r: r["total_freq"], reverse=True)
    return rows
