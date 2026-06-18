#!/usr/bin/env python3
"""
Exp1/plot_further_ngrams.py
===========================

为 FurtherWork.md 绘制 2-gram / 3-gram 的 top pattern 对比图，重点展示
流水线（ARITH-MEM / LOAD-COMP-STORE）之外的统计显著模式。

输入：
  - Exp1/data/*_bigrams.csv（原始三语料库的 2-gram）
  - Exp1/data/further_work/ngrams/*_trigrams.csv（3-gram）

输出：
  - Exp1/data/further_work/further_2gram_patterns.png
  - Exp1/data/further_work/further_3gram_coarse_patterns.png
  - Exp1/data/further_work/further_3gram_fine_patterns.png
"""

import csv
from pathlib import Path

import matplotlib.pyplot as plt


# 与 analyze.py 保持一致的总指令数
total_instructions: dict[str, int] = {
    "expert": 23396,
    "llvm": 8983,
    "apple": 11642,
    "llvm_fixed_constK_o3plus": 1250,
    "llvm_fixed_varK_o3plus": 374,
    "llvm_variable_o3plus": 1780,
    "apple_fixed_constK_o3plus": 1165,
    "apple_fixed_varK_o3plus": 1895,
    "apple_variable_o3plus": 2988,
}


def load_ngrams(csv_path: Path) -> dict[str, int]:
    """读取 ngram CSV，返回 {ngram: count}（按 rank 升序）。"""
    ngrams: dict[str, int] = {}
    with open(csv_path, encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            ngrams[row["ngram"]] = int(row["count"])
    return ngrams


def density(count: int, total: int, n: int) -> float:
    """n-gram 密度 = count / (total - (n - 1))。"""
    denom = total - (n - 1)
    return count / denom if denom > 0 else 0.0


def collect_top(
    corpus_names: list[str],
    ngram_dir: Path,
    suffix: str,
    n: int,
    top_k: int = 12,
) -> tuple[list[str], dict[str, dict[str, float]]]:
    """
    返回：
      - 在所有语料中综合出现次数最高的 top_k 个 ngram 模式（用于 x 轴）
      - 每个语料在这些模式上的密度
    """
    corpus_data: dict[str, dict[str, int]] = {}
    all_counts: dict[str, int] = {}

    for name in corpus_names:
        path = ngram_dir / f"{name}_{suffix}.csv"
        if not path.exists():
            raise FileNotFoundError(path)
        ng = load_ngrams(path)
        corpus_data[name] = ng
        for pattern, count in ng.items():
            all_counts[pattern] = all_counts.get(pattern, 0) + count

    top_patterns = [
        p for p, _ in sorted(all_counts.items(), key=lambda kv: -kv[1])[:top_k]
    ]

    densities: dict[str, dict[str, float]] = {}
    for name in corpus_names:
        total = total_instructions[name]
        densities[name] = {}
        for pattern in top_patterns:
            count = corpus_data[name].get(pattern, 0)
            densities[name][pattern] = density(count, total, n)

    return top_patterns, densities


def shorten(pattern: str) -> str:
    """把长模式标签缩短，让图表更易读。"""
    return pattern.replace("ARITH.VEC.FP", "VFP") \
                  .replace("MEM-LD.SCALAR", "LD-S") \
                  .replace("MEM-ST.SCALAR", "ST-S") \
                  .replace("CTRL.DIRECT", "CTRL") \
                  .replace("CMP.BRANCH", "CMP-BR")


def palette(name: str) -> str:
    """为不同语料库分配一致颜色。"""
    return {
        "expert": "#636EFA",
        "llvm": "#4C78A8",
        "apple": "#F58518",
        "llvm_fixed_constK_o3plus": "#72B7B2",
        "llvm_fixed_varK_o3plus": "#54A24B",
        "llvm_variable_o3plus": "#A6CEE3",
        "apple_fixed_constK_o3plus": "#FDBF6F",
        "apple_fixed_varK_o3plus": "#B15928",
        "apple_variable_o3plus": "#FDD0A2",
    }.get(name, "#999999")


def label(name: str) -> str:
    """图例/坐标轴显示名称。"""
    return {
        "expert": "expert",
        "llvm": "llvm (full)",
        "apple": "apple (full)",
        "llvm_fixed_constK_o3plus": "llvm fc O3+",
        "llvm_fixed_varK_o3plus": "llvm fv O3+",
        "llvm_variable_o3plus": "llvm var O3+",
        "apple_fixed_constK_o3plus": "apple fc O3+",
        "apple_fixed_varK_o3plus": "apple fv O3+",
        "apple_variable_o3plus": "apple var O3+",
    }.get(name, name)


def plot_grouped_bars(
    patterns: list[str],
    densities: dict[str, dict[str, float]],
    corpora: list[str],
    title: str,
    xlabel: str,
    out_path: Path,
    figsize: tuple[int, int] = (12, 8),
) -> None:
    """绘制分组水平柱状图。"""
    n_patterns = len(patterns)
    n_corpora = len(corpora)
    bar_height = 0.7
    group_height = bar_height * n_corpora + 0.3
    y_positions = [i * group_height for i in range(n_patterns)]

    fig, ax = plt.subplots(figsize=figsize)

    for idx, name in enumerate(corpora):
        vals = [densities[name][p] for p in patterns]
        offset = (idx - (n_corpora - 1) / 2) * (bar_height + 0.05)
        ax.barh(
            [y + offset for y in y_positions],
            vals,
            height=bar_height,
            color=palette(name),
            edgecolor="black",
            linewidth=0.4,
            label=label(name),
        )

    ax.set_yticks(y_positions)
    ax.set_yticklabels([shorten(p) for p in patterns], fontsize=10)
    ax.invert_yaxis()
    ax.set_xlabel(xlabel, fontsize=11)
    ax.set_title(title, fontsize=13, fontweight="bold")
    ax.grid(axis="x", linestyle=":", alpha=0.6)
    ax.legend(loc="lower right", fontsize=9)

    plt.tight_layout()
    plt.savefig(out_path, dpi=300, bbox_inches="tight")
    print(f"Wrote {out_path}")
    plt.close(fig)


def main() -> int:
    exp_dir = Path(__file__).resolve().parent
    data_dir = exp_dir / "data"
    ngram_dir = data_dir / "further_work" / "ngrams"
    out_dir = data_dir / "further_work"
    out_dir.mkdir(parents=True, exist_ok=True)

    # ---------- 2-gram coarse：展示原始三语料库中除 ARITH-MEM 外还有什么显著模式 ----------
    corpora_2g = ["expert", "llvm", "apple"]
    patterns_2g, densities_2g = collect_top(
        corpora_2g, data_dir, "coarse_bigrams", n=2, top_k=12
    )
    plot_grouped_bars(
        patterns_2g,
        densities_2g,
        corpora_2g,
        title="Top-12 coarse 2-gram patterns (density per instruction)",
        xlabel="pattern density",
        out_path=out_dir / "further_2gram_patterns.png",
        figsize=(12, 8),
    )

    # ---------- 3-gram coarse ----------
    corpora_3g_coarse = ["expert", "llvm", "apple"]
    patterns_3g_c, densities_3g_c = collect_top(
        corpora_3g_coarse, ngram_dir, "coarse_trigrams", n=3, top_k=12
    )
    plot_grouped_bars(
        patterns_3g_c,
        densities_3g_c,
        corpora_3g_coarse,
        title="Top-12 coarse 3-gram patterns (density per instruction)",
        xlabel="pattern density",
        out_path=out_dir / "further_3gram_coarse_patterns.png",
        figsize=(12, 8),
    )

    # ---------- 3-gram fine：包含 O3+ 子语料库，展示流水线之外的精细模式 ----------
    corpora_3g_fine = [
        "expert",
        "llvm",
        "apple",
        "llvm_fixed_constK_o3plus",
        "llvm_fixed_varK_o3plus",
        "llvm_variable_o3plus",
        "apple_fixed_constK_o3plus",
        "apple_fixed_varK_o3plus",
        "apple_variable_o3plus",
    ]
    # 过滤掉不存在的语料（安全起见）
    corpora_3g_fine = [
        c for c in corpora_3g_fine
        if (ngram_dir / f"{c}_fine_trigrams.csv").exists()
    ]
    patterns_3g_f, densities_3g_f = collect_top(
        corpora_3g_fine, ngram_dir, "fine_trigrams", n=3, top_k=14
    )
    plot_grouped_bars(
        patterns_3g_f,
        densities_3g_f,
        corpora_3g_fine,
        title="Top-14 fine 3-gram patterns (density per instruction)",
        xlabel="pattern density",
        out_path=out_dir / "further_3gram_fine_patterns.png",
        figsize=(13, 10),
    )

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
