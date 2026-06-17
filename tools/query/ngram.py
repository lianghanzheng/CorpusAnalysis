#!/usr/bin/env python3
"""
tools/query/ngram.py
====================
N-Gram 查询。

在每个 symbol 段内部生成 tag/opcode 的连续 n-gram，并统计全局频率。
"""

from collections import Counter
from typing import Dict, Iterable, List, Tuple

from ..mark.marking import MarkedInstruction


_VALID_FIELDS = {"fine_tag", "coarse_tag", "opcode"}


def _validate_field(field: str) -> None:
    if field not in _VALID_FIELDS:
        raise ValueError(f"Invalid field: {field!r}. Valid: {_VALID_FIELDS}")


def ngrams_per_segment(
    corpus_data: Dict[str, Dict],
    n: int = 2,
    field: str = "fine_tag",
) -> Iterable[Tuple[str, str, Tuple[str, ...]]]:
    """逐段生成 n-gram。

    Yields
    ------
    (filename, func_name, ngram_tuple)
    """
    if n < 1:
        raise ValueError(f"n must be >= 1, got {n}")
    _validate_field(field)

    for filename, file_data in corpus_data.items():
        for func_name, seq in file_data.get("functions", {}).items():
            if len(seq) < n:
                continue
            tokens = [getattr(mi, field) for mi in seq]
            for i in range(len(seq) - n + 1):
                yield filename, func_name, tuple(tokens[i : i + n])


def ngram_counts(
    corpus_data: Dict[str, Dict],
    n: int = 2,
    field: str = "fine_tag",
) -> Counter:
    """统计语料库中 n-gram 的全局出现次数。"""
    counts: Counter = Counter()
    for _, _, ngram in ngrams_per_segment(corpus_data, n=n, field=field):
        counts[ngram] += 1
    return counts


def top_ngrams(
    corpus_data: Dict[str, Dict],
    n: int = 2,
    field: str = "fine_tag",
    top_k: int = 20,
) -> List[Tuple[Tuple[str, ...], int]]:
    """返回频率最高的前 k 个 n-gram。"""
    counts = ngram_counts(corpus_data, n=n, field=field)
    return counts.most_common(top_k)


def ngram_coverage(
    corpus_data: Dict[str, Dict],
    n: int = 2,
    field: str = "fine_tag",
) -> Dict[str, int]:
    """统计每个 n-gram 覆盖了多少个不同文件。"""
    files_by_ngram: Dict[Tuple[str, ...], set] = {}
    for filename, _, ngram in ngrams_per_segment(corpus_data, n=n, field=field):
        files_by_ngram.setdefault(ngram, set()).add(filename)
    return {ngram: len(files) for ngram, files in files_by_ngram.items()}


def format_ngram(ngram: Tuple[str, ...]) -> str:
    """将 n-gram 元组格式化为可读字符串。"""
    return " -> ".join(ngram)
