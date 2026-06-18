#!/usr/bin/env python3
"""
tools/query/query.py
====================
语料库查询与分析模块。

职责：对已标注语料进行统计、筛选、聚合和跨函数/跨文件比较。

依赖：tools.tag_taxonomy、tools.mark.marking（MarkedInstruction）
"""

import operator
import re
from collections import Counter
from dataclasses import dataclass
from typing import Callable, Dict, List, Optional, Tuple

from ..mark.marking import MarkedInstruction


@dataclass
class FunctionStats:
    """函数级标签统计。"""

    total_ops: int
    arith_density: float
    arith_vec_ratio: float
    arith_scalar_ratio: float
    mem_ld_ratio: float
    mem_st_ratio: float
    ctrl_density: float
    max_arith_chain: int
    tag_counts: Dict[str, int]


# 简单谓词操作符：字段名 操作符 数值
_OPS = {
    ">": operator.gt,
    "<": operator.lt,
    ">=": operator.ge,
    "<=": operator.le,
    "==": operator.eq,
    "!=": operator.ne,
}


# ============================================================
# 统计计算
# ============================================================

def compute_function_stats(marked_seq: List[MarkedInstruction]) -> FunctionStats:
    """给定一个函数的标签序列，计算多级统计。"""
    n = len(marked_seq)
    if n == 0:
        return FunctionStats(0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, {})

    coarse_counts = Counter(mi.coarse_tag for mi in marked_seq)
    fine_counts = Counter(mi.fine_tag for mi in marked_seq)

    arith = coarse_counts.get("ARITH", 0)
    arith_vec = sum(c for tag, c in fine_counts.items() if tag.startswith("ARITH.VEC"))
    arith_scalar = sum(c for tag, c in fine_counts.items() if tag.startswith("ARITH.SCALAR"))

    mem_ld = sum(c for tag, c in fine_counts.items() if tag.startswith("MEM.LD"))
    mem_st = sum(c for tag, c in fine_counts.items() if tag.startswith("MEM.ST"))
    ctrl = coarse_counts.get("CTRL", 0)

    # 最长连续 ARITH 链
    max_chain = 0
    cur = 0
    for mi in marked_seq:
        if mi.coarse_tag == "ARITH":
            cur += 1
            if cur > max_chain:
                max_chain = cur
        else:
            cur = 0

    return FunctionStats(
        total_ops=n,
        arith_density=round(arith / n, 4),
        arith_vec_ratio=round(arith_vec / max(1, arith), 4),
        arith_scalar_ratio=round(arith_scalar / max(1, arith), 4),
        mem_ld_ratio=round(mem_ld / n, 4),
        mem_st_ratio=round(mem_st / n, 4),
        ctrl_density=round(ctrl / n, 4),
        max_arith_chain=max_chain,
        tag_counts=dict(coarse_counts),
    )


def corpus_summary(corpus_data: Dict[str, Dict]) -> Dict:
    """计算整个语料库的汇总统计。"""
    total_files = len(corpus_data)
    total_funcs = sum(len(fd["functions"]) for fd in corpus_data.values())
    total_insts = sum(
        len(seq) for fd in corpus_data.values() for seq in fd["functions"].values()
    )

    coarse_counts = Counter()
    fine_counts = Counter()
    vec_count = 0
    scalar_count = 0

    for fd in corpus_data.values():
        for seq in fd["functions"].values():
            for mi in seq:
                coarse_counts[mi.coarse_tag] += 1
                fine_counts[mi.fine_tag] += 1
                if mi.fine_tag.startswith(
                    ("ARITH.VEC", "MEM.LD.VEC", "MEM.ST.VEC", "LOGIC.VEC")
                ):
                    vec_count += 1
                else:
                    scalar_count += 1

    return {
        "files": total_files,
        "functions": total_funcs,
        "instructions": total_insts,
        "coarse_counts": dict(coarse_counts),
        "fine_counts": dict(fine_counts.most_common(15)),
        "vector_count": vec_count,
        "scalar_count": scalar_count,
        "vector_ratio": round(vec_count / max(1, total_insts), 4),
        "scalar_ratio": round(scalar_count / max(1, total_insts), 4),
    }


# ============================================================
# 查询与筛选
# ============================================================

def parse_predicate(expr: str) -> Callable[[FunctionStats], bool]:
    """解析简单谓词表达式，如 'arith_vec_ratio > 0.5'。

    支持的字段：total_ops, arith_density, arith_vec_ratio, arith_scalar_ratio,
               mem_ld_ratio, mem_st_ratio, ctrl_density, max_arith_chain
    支持的操作符：>, <, >=, <=, ==, !=
    """
    pattern = re.compile(r"^\s*(\w+)\s*(>=|<=|==|!=|>|<)\s*([0-9.]+)\s*$")
    m = pattern.match(expr)
    if not m:
        raise ValueError(
            f"Invalid predicate: {expr!r}. Expected format like 'arith_vec_ratio > 0.5'"
        )
    field, op_str, val_str = m.groups()
    if field not in FunctionStats.__dataclass_fields__:
        raise ValueError(
            f"Unknown field: {field!r}. Valid fields: "
            f"{list(FunctionStats.__dataclass_fields__.keys())}"
        )
    op = _OPS[op_str]
    val = float(val_str)
    return lambda stats: op(getattr(stats, field), val)


def query_by_predicate(
    corpus_data: Dict[str, Dict],
    predicate: Callable[[FunctionStats], bool],
) -> List[Tuple[str, str, FunctionStats]]:
    """跨语料库查询满足谓词的函数。

    Returns
    -------
    list of (filename, func_name, stats)
    """
    results: List[Tuple[str, str, FunctionStats]] = []
    for filename, fd in corpus_data.items():
        for func_name, seq in fd["functions"].items():
            stats = compute_function_stats(seq)
            if predicate(stats):
                results.append((filename, func_name, stats))
    return results


def rank_functions(
    corpus_data: Dict[str, Dict],
    metric: str,
    top_k: int = 10,
) -> List[Tuple[str, str, float]]:
    """按指定指标对函数排序，返回 Top-K。

    支持的指标同 parse_predicate 中的字段。
    """
    if metric not in FunctionStats.__dataclass_fields__:
        raise ValueError(f"Unknown metric: {metric}")

    scored: List[Tuple[str, str, float]] = []
    for filename, fd in corpus_data.items():
        for func_name, seq in fd["functions"].items():
            stats = compute_function_stats(seq)
            scored.append((filename, func_name, getattr(stats, metric)))

    scored.sort(key=lambda x: x[2], reverse=True)
    return scored[:top_k]


# ============================================================
# 标量 vs 向量分布
# ============================================================

def scalar_vector_distribution(corpus_data: Dict[str, Dict]) -> Dict:
    """统计整个语料库的标量/向量指令分布。"""
    total_vec = 0
    total_scalar = 0
    for fd in corpus_data.values():
        for seq in fd["functions"].values():
            for mi in seq:
                if mi.fine_tag.startswith(
                    ("ARITH.VEC", "MEM.LD.VEC", "MEM.ST.VEC", "LOGIC.VEC")
                ):
                    total_vec += 1
                else:
                    total_scalar += 1
    total = total_vec + total_scalar
    return {
        "vector": total_vec,
        "scalar": total_scalar,
        "vector_ratio": round(total_vec / max(1, total), 4),
        "scalar_ratio": round(total_scalar / max(1, total), 4),
    }
