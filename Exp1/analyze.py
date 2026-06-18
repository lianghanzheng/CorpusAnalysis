#!/usr/bin/env python3
"""
Exp1/analyze.py
==============================

支持三层对比：
1. 原始三语料库宏观对比（expert / llvm / apple）
2. 按编译器边界条件细化的对比：
   - fixed_constK：M/N/K 均在编译期固定
   - fixed_varK：仅 M/N tile 固定，K 运行时可变
   - variable：典型通用实现，边界完全运行时确定
3. 上述每个子集的 O3+ 版本（仅保留 O3 / O3_aggressive，排除 O0 / O2）

输入：由 tools.query.cli --ngram 2 导出的 bigram CSV（位于 Exp1/data/ 与 Exp1/data/subcorpora_ngrams/）。
输出：Exp1/transition_summary.csv、Exp1/transition_summary_by_bound.csv、Exp1/transition_summary_o3plus.csv。

转换密度 = 目标 bigram 出现次数 / (语料总指令数 - 1)
"""

import csv
import sys
from pathlib import Path


def _exp_dir() -> Path:
    """返回本脚本所在的 Exp1 目录。"""
    return Path(__file__).resolve().parent


def second_level(tag: str) -> str:
    """从语料库实际使用的 fine_tag 格式提取二级标签。

    语料库格式示例：
      ARITH.VEC.FP     -> ARITH.VEC
      MEM-LD.SCALAR    -> MEM-LD
      CTRL.DIRECT      -> CTRL.DIRECT
    """
    parts = tag.split(".")
    if len(parts) == 1:
        return tag
    # MEM-LD / MEM-ST 这类带连字符的一级标签自身即为二级
    if "-" in parts[0]:
        return parts[0]
    return ".".join(parts[:2])


def load_bigrams(csv_path: Path) -> dict[tuple[str, str], int]:
    """读取 bigram CSV，返回 {(t1, t2): count}。"""
    bigrams: dict[tuple[str, str], int] = {}
    with open(csv_path, encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            ngram = row["ngram"]
            count = int(row["count"])
            t1, t2 = ngram.split(" -> ")
            bigrams[(t1.strip(), t2.strip())] = count
    return bigrams


def transition_count(bigrams: dict[tuple[str, str], int], predicate) -> int:
    """统计满足谓词的所有 bigram 出现次数之和。"""
    return sum(count for (t1, t2), count in bigrams.items() if predicate(t1, t2))


def coarse_compute_to_load(t1: str, t2: str) -> bool:
    return t1 == "ARITH" and t2 == "MEM"


def coarse_load_to_compute(t1: str, t2: str) -> bool:
    return t1 == "MEM" and t2 == "ARITH"


def coarse_compute_mem_any(t1: str, t2: str) -> bool:
    return (t1 == "ARITH" and t2 == "MEM") or (t1 == "MEM" and t2 == "ARITH")


def fine_vec_fp_to_ld(t1: str, t2: str) -> bool:
    return t1 == "ARITH.VEC.FP" and t2.startswith("MEM-LD")


def fine_ld_to_vec_fp(t1: str, t2: str) -> bool:
    return t1.startswith("MEM-LD") and t2 == "ARITH.VEC.FP"


def fine_vec_fp_ld_any(t1: str, t2: str) -> bool:
    return fine_vec_fp_to_ld(t1, t2) or fine_ld_to_vec_fp(t1, t2)


def second_level_vec_to_ld(t1: str, t2: str) -> bool:
    return second_level(t1) == "ARITH.VEC" and second_level(t2) == "MEM-LD"


def second_level_ld_to_vec(t1: str, t2: str) -> bool:
    return second_level(t1) == "MEM-LD" and second_level(t2) == "ARITH.VEC"


def second_level_vec_ld_any(t1: str, t2: str) -> bool:
    return second_level_vec_to_ld(t1, t2) or second_level_ld_to_vec(t1, t2)


METRICS = [
    ("coarse_arith_to_mem", coarse_compute_to_load),
    ("coarse_mem_to_arith", coarse_load_to_compute),
    ("coarse_arith_mem_any", coarse_compute_mem_any),
    ("fine_vecfp_to_ld", fine_vec_fp_to_ld),
    ("fine_ld_to_vecfp", fine_ld_to_vec_fp),
    ("fine_vecfp_ld_any", fine_vec_fp_ld_any),
    ("second_vec_to_ld", second_level_vec_to_ld),
    ("second_ld_to_vec", second_level_ld_to_vec),
    ("second_vec_ld_any", second_level_vec_ld_any),
]


def analyze_corpora(
    configs: list[tuple[str, int, Path]],
    title: str,
) -> list[dict]:
    """对给定语料配置列表计算转换密度指标。"""
    print(f"\n{title}")
    print("=" * 70)

    rows = []
    for corpus, total, ngram_dir in configs:
        denom = total - 1
        fine_path = ngram_dir / f"{corpus}_fine_bigrams.csv"
        coarse_path = ngram_dir / f"{corpus}_coarse_bigrams.csv"

        fine_bigrams = load_bigrams(fine_path)
        coarse_bigrams = load_bigrams(coarse_path)

        print(f"\nCorpus: {corpus} ({total:,} instructions)")
        row = {"corpus": corpus, "total_instructions": total}

        for name, pred in METRICS:
            bigrams = coarse_bigrams if name.startswith("coarse_") else fine_bigrams
            count = transition_count(bigrams, pred)
            rate = count / denom
            row[name] = count
            row[f"{name}_rate"] = round(rate, 6)
            display_name = name.replace("_", " ")
            print(f"  {display_name:30s}: {count:6d}  rate={rate:.4f}")

        rows.append(row)

    return rows


def write_csv(rows: list[dict], path: Path) -> None:
    """将结果写入 CSV。"""
    fieldnames = (
        ["corpus", "total_instructions"]
        + [name for name, _ in METRICS]
        + [f"{name}_rate" for name, _ in METRICS]
    )
    with open(path, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)
    print(f"\nWrote summary to {path}")


def main() -> int:
    exp_dir = _exp_dir()
    data_dir = exp_dir / "data"
    subgroup_dir = data_dir / "subcorpora_ngrams"

    if not data_dir.exists():
        print(f"Error: {data_dir} does not exist. Run CLI ngram export first.", file=sys.stderr)
        return 1

    # 语料总指令数（由 tools.query.cli --summary 获得）
    original_configs: list[tuple[str, int, Path]] = [
        ("expert", 23396, data_dir),
        ("llvm", 8983, data_dir),
        ("apple", 11642, data_dir),
    ]

    subgroup_configs: list[tuple[str, int, Path]] = [
        ("expert", 23396, data_dir),
        ("llvm_fixed_constK", 3371, subgroup_dir),
        ("llvm_fixed_varK", 2491, subgroup_dir),
        ("llvm_variable", 3121, subgroup_dir),
        ("apple_fixed_constK", 3284, subgroup_dir),
        ("apple_fixed_varK", 4018, subgroup_dir),
        ("apple_variable", 4340, subgroup_dir),
    ]

    o3plus_configs: list[tuple[str, int, Path]] = [
        ("expert", 23396, data_dir),
        ("llvm_fixed_constK_o3plus", 1250, subgroup_dir),
        ("llvm_fixed_varK_o3plus", 374, subgroup_dir),
        ("llvm_variable_o3plus", 1780, subgroup_dir),
        ("apple_fixed_constK_o3plus", 1165, subgroup_dir),
        ("apple_fixed_varK_o3plus", 1895, subgroup_dir),
        ("apple_variable_o3plus", 2988, subgroup_dir),
    ]

    original_rows = analyze_corpora(original_configs, "C3 compute-to-load transition analysis (original)")
    write_csv(original_rows, exp_dir / "transition_summary.csv")

    subgroup_rows = analyze_corpora(subgroup_configs, "C3 compute-to-load transition analysis (by bound type)")
    write_csv(subgroup_rows, exp_dir / "transition_summary_by_bound.csv")

    o3plus_rows = analyze_corpora(o3plus_configs, "C3 compute-to-load transition analysis (O3+)")
    write_csv(o3plus_rows, exp_dir / "transition_summary_o3plus.csv")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
