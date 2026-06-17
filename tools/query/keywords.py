#!/usr/bin/env python3
"""
tools/query/keywords.py
=======================
关键词分析。

在 symbol 段粒度上计算 tag/opcode 的全局频率、文档频率、TF-IDF-like 分数，
以及两个子语料库之间的关键性（keyness）。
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


def _iter_tokens(
    corpus_data: Dict[str, Dict], field: str
) -> Tuple[Counter, Dict[str, int]]:
    """遍历语料库，返回全局词频与文档频率。"""
    freq: Counter = Counter()
    doc_freq: Dict[str, int] = {}
    for file_data in corpus_data.values():
        for seq in file_data.get("functions", {}).values():
            seen = set()
            for mi in seq:
                token = _get_token(mi, field)
                freq[token] += 1
                if token not in seen:
                    seen.add(token)
                    doc_freq[token] = doc_freq.get(token, 0) + 1
    return freq, doc_freq


def frequency_counts(corpus_data: Dict[str, Dict], field: str = "fine_tag") -> Counter:
    """返回全局词频 Counter。"""
    _validate_field(field)
    freq, _ = _iter_tokens(corpus_data, field)
    return freq


def document_frequency(corpus_data: Dict[str, Dict], field: str = "fine_tag") -> Dict[str, int]:
    """返回每个 token 出现的 symbol 段数量。"""
    _validate_field(field)
    _, doc_freq = _iter_tokens(corpus_data, field)
    return doc_freq


def tfidf_scores(
    corpus_data: Dict[str, Dict],
    field: str = "fine_tag",
) -> List[Tuple[str, float]]:
    """计算简单的 TF-IDF-like 分数。

    以 symbol 段为“文档”：
      tf(token, doc)  = count(token, doc) / len(doc)
      idf(token)      = log(N / df(token))，N 为段总数
      score(token)    = sum over docs tf * idf
    """
    _validate_field(field)

    doc_counters: List[Counter] = []
    df: Dict[str, int] = {}
    for file_data in corpus_data.values():
        for seq in file_data.get("functions", {}).values():
            if not seq:
                continue
            counter: Counter = Counter(getattr(mi, field) for mi in seq)
            doc_counters.append(counter)
            for token in counter:
                df[token] = df.get(token, 0) + 1

    n_docs = len(doc_counters)
    scores: Dict[str, float] = {}
    for counter in doc_counters:
        doc_len = sum(counter.values())
        if doc_len == 0:
            continue
        for token, count in counter.items():
            tf = count / doc_len
            idf = math.log(n_docs / max(1, df[token]))
            scores[token] = scores.get(token, 0.0) + tf * idf

    return sorted(scores.items(), key=lambda x: x[1], reverse=True)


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

    # 按条件熵降序，方便一眼看出内部最丰富的 tag
    rows.sort(key=lambda r: r["conditional_entropy"], reverse=True)
    return rows


def keyness_scores(
    corpus_a: Dict[str, Dict],
    corpus_b: Dict[str, Dict],
    field: str = "fine_tag",
) -> List[Tuple[str, float]]:
    """用对数似然比（Log-Likelihood Ratio）计算两个子语料库的关键性。

    返回的分数越高，表示该 token 在 corpus_a 中相对越“关键”；
    分数为负则越偏向 corpus_b。
    """
    _validate_field(field)

    freq_a, _ = _iter_tokens(corpus_a, field)
    freq_b, _ = _iter_tokens(corpus_b, field)

    size_a = sum(freq_a.values())
    size_b = sum(freq_b.values())
    if size_a == 0 or size_b == 0:
        raise ValueError("Cannot compute keyness on empty corpus")

    total = size_a + size_b
    scores: Dict[str, float] = {}

    for token in set(freq_a.keys()).union(freq_b.keys()):
        a = freq_a.get(token, 0)
        b = freq_b.get(token, 0)

        # 加 1 平滑，避免 log(0)
        a_smooth = a + 1
        b_smooth = b + 1

        expected_a = (a + b) * size_a / total
        expected_b = (a + b) * size_b / total

        # 对数似然比
        llr = 2 * (
            a_smooth * math.log(a_smooth / max(expected_a, 1e-12))
            + b_smooth * math.log(b_smooth / max(expected_b, 1e-12))
        )

        # 符号表示偏向哪一侧
        ratio_a = a / size_a
        ratio_b = b / size_b
        if ratio_b > ratio_a:
            llr = -llr
        scores[token] = llr

    return sorted(scores.items(), key=lambda x: x[1], reverse=True)


# ============================================================
# Tag 分布（用于长尾分析与绘图）
# ============================================================


def tag_distribution(
    corpus_data: Dict[str, Dict],
    field: str = "fine_tag",
) -> List[Dict[str, float]]:
    """返回按频次降序排列的 tag 分布表。

    field 支持 fine_tag、coarse_tag、second_level、opcode。

    每个元素是一个字典，包含：
      - rank: 排名（从 1 开始）
      - tag: tag 名称
      - count: 出现次数
      - frequency: 占总指令比例
      - cumulative_frequency: 累计频率
    """
    _validate_field(field)
    freq = frequency_counts(corpus_data, field=field)
    total = sum(freq.values())
    if total == 0:
        return []

    rows: List[Dict[str, float]] = []
    cumulative = 0.0
    for rank, (tag, count) in enumerate(freq.most_common(), start=1):
        f = count / total
        cumulative += f
        rows.append(
            {
                "rank": rank,
                "tag": tag,
                "count": count,
                "frequency": round(f, 6),
                "cumulative_frequency": round(cumulative, 6),
            }
        )
    return rows
