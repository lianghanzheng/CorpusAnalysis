#!/usr/bin/env python3
"""
Exp2/corpus_long_tail/plot_long_tail.py
=======================================

绘制细粒度标签（fine_tag）的分布图，采用 Top-15 + Others 的分组柱状图形式，
避免编译器不同优化级别之间因零值导致的折线断崖问题。

数据通过 ``python -m tools.query.cli --keywords --keywords-output ... --keywords-format csv``
导出为 CSV，再由本脚本读取、聚合、绘图。输出两张图片：

1. ``expert_long_tail.png``
   - 单张分组柱状图，对比 OpenBLAS、BLIS、KleidiAI 的 Top-15 fine tags 及 Others

2. ``compiler_long_tail.png``
   - 1×3 分组柱状图，每张子图对比一个编译器下的 5 种编译配置

绘图风格参考 ``benchmarks/sgemm/L3/plot_compiler_comparison.py``。

用法：
    python Exp2/corpus_long_tail/plot_long_tail.py
"""

import csv
import json
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path
from typing import Dict, List, Tuple

# ---------------------------------------------------------------------------
# Paths
# ---------------------------------------------------------------------------
SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parent.parent
ANNOTATED_DIR = REPO_ROOT / "annoted_corpus"
OUTPUT_DIR = SCRIPT_DIR

EXPERT_INPUT = ANNOTATED_DIR / "expert_tagged.json"
COMPILER_INPUTS = {
    "Apple Clang": ANNOTATED_DIR / "apple_tagged.json",
    "LLVM": ANNOTATED_DIR / "llvm_tagged.json",
    "GCC": ANNOTATED_DIR / "gcc_tagged.json",
}

TOP_N = 15

# ---------------------------------------------------------------------------
# CSV export via tools.query.cli
# ---------------------------------------------------------------------------


def _export_csv(input_json: Path, output_csv: Path) -> None:
    """调用 tools.query.cli 导出 fine_tag 分布 CSV。"""
    cmd = [
        sys.executable,
        "-m",
        "tools.query.cli",
        str(input_json),
        "--keywords",
        "--keywords-field",
        "fine_tag",
        "--keywords-output",
        str(output_csv),
        "--keywords-format",
        "csv",
    ]
    subprocess.run(cmd, check=True, cwd=REPO_ROOT)


def _load_csv_distribution(csv_path: Path) -> Tuple[List[str], List[int], List[float]]:
    """从 CSV 读取 tag 名称及 rank-frequency 序列。"""
    tags: List[str] = []
    ranks: List[int] = []
    freqs: List[float] = []
    with open(csv_path, "r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f)
        for row in reader:
            tags.append(row["tag"])
            ranks.append(int(row["rank"]))
            freqs.append(float(row["frequency"]))
    return tags, ranks, freqs


# ---------------------------------------------------------------------------
# Corpus splitting helpers
# ---------------------------------------------------------------------------


def _load_json(path: Path) -> Dict:
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def _save_json(path: Path, data: Dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f)


def _split_corpus_by_prefix(
    corpus_data: Dict, prefix_map: Dict[str, str]
) -> Dict[str, Dict]:
    """按文件名前缀将语料库切分为多个子库。

    prefix_map: {输出名称: 文件名前缀}
    """
    result = {name: {"meta": dict(corpus_data.get("meta", {})), "files": {}}
              for name in prefix_map}
    for fname, file_data in corpus_data.get("files", {}).items():
        for name, prefix in prefix_map.items():
            if fname.startswith(prefix):
                result[name]["files"][fname] = file_data
                break
    return result


def _split_corpus_by_suffix(
    corpus_data: Dict, suffix_map: Dict[str, str]
) -> Dict[str, Dict]:
    """按文件名后缀（不含 .dis.s）将语料库切分为多个子库。

    suffix_map: {输出名称: 文件名后缀}
    """
    result = {name: {"meta": dict(corpus_data.get("meta", {})), "files": {}}
              for name in suffix_map}
    for fname, file_data in corpus_data.get("files", {}).items():
        stem = fname.replace(".dis.s", "")
        for name, suffix in suffix_map.items():
            if stem.endswith(suffix):
                result[name]["files"][fname] = file_data
                break
    return result


# ---------------------------------------------------------------------------
# Aggregation: Top-N + Others
# ---------------------------------------------------------------------------


def _top_n_others(
    series: Dict[str, Tuple[List[str], List[int], List[float]]],
    top_n: int = TOP_N,
) -> Tuple[List[str], Dict[str, List[float]]]:
    """聚合各序列的 Top-N 标签，其余合并为 Others。

    返回统一的类别顺序（Top-N 标签 + "Others"）以及每个序列在这些类别上的频率。
    Top-N 按所有序列的聚合频率排序。
    """
    aggregate: Counter = Counter()
    freq_maps: Dict[str, Dict[str, float]] = {}
    for name, (tags, _ranks, freqs) in series.items():
        freq_map = {tag: f for tag, f in zip(tags, freqs)}
        freq_maps[name] = freq_map
        for tag, f in freq_map.items():
            aggregate[tag] += f

    top_tags = [tag for tag, _ in aggregate.most_common(top_n)]
    categories = top_tags + ["Others"]

    aligned: Dict[str, List[float]] = {}
    for name, freq_map in freq_maps.items():
        row = []
        others = 0.0
        for tag, f in freq_map.items():
            if tag in top_tags:
                row.append(f)
            else:
                others += f
        # 按 top_tags 的顺序填充
        ordered = [freq_map.get(tag, 0.0) for tag in top_tags] + [others]
        aligned[name] = ordered

    return categories, aligned


# ---------------------------------------------------------------------------
# Plotting style (aligned with benchmarks/sgemm/L3/plot_compiler_comparison.py)
# ---------------------------------------------------------------------------

# Publication-friendly palette
_COLOR_PALETTE = [
    "#0173B2",  # blue
    "#DE8F05",  # orange
    "#029E73",  # green
    "#D55E00",  # red-orange
    "#CC78BC",  # purple
    "#999999",  # gray
]

_HATCH_PATTERNS = ["", "//", "\\", "--", "++"]


def _setup_matplotlib():
    import matplotlib.pyplot as plt

    plt.rcParams.update(
        {
            "font.family": "serif",
            "font.size": 10,
            "axes.labelsize": 11,
            "axes.titlesize": 12,
            "xtick.labelsize": 8,
            "ytick.labelsize": 9,
            "legend.fontsize": 9,
            "figure.dpi": 300,
            "savefig.dpi": 300,
            "axes.grid": True,
            "grid.linestyle": "--",
            "grid.alpha": 0.5,
            "grid.linewidth": 0.5,
            "pdf.fonttype": 42,
        }
    )
    return plt


def _finalize_ax(ax, title: str, categories: List[str], show_ylabel: bool = True):
    import matplotlib.ticker as ticker

    ax.set_xticks(range(len(categories)))
    ax.set_xticklabels(categories, rotation=45, ha="right", fontsize=7)
    if show_ylabel:
        ax.set_ylabel("Frequency (%)", fontsize=10)
    ax.set_title(title, fontsize=11)
    ax.set_yscale("log", base=2)
    # log 轴无法显示 0，底部设为 0.001%
    ax.set_ylim(1e-5, 1.0)
    # 手动指定“干净”的百分比刻度，避免 3.12%、0.049% 等 2 的幂次分数
    nice_ticks = [1e-4, 1e-3, 1e-2, 0.1, 0.25, 0.5, 1.0]
    nice_labels = ["0.01%", "0.1%", "1%", "10%", "25%", "50%", "100%"]
    ax.yaxis.set_major_locator(ticker.FixedLocator(nice_ticks))
    ax.yaxis.set_major_formatter(ticker.FixedFormatter(nice_labels))
    ax.yaxis.set_minor_locator(ticker.NullLocator())
    ax.grid(True, which="major", axis="y", linestyle="--", alpha=0.6)


# ---------------------------------------------------------------------------
# Main workflow
# ---------------------------------------------------------------------------


def _export_sub_corpus_distributions(
    corpus_data: Dict,
    split_map: Dict[str, str],
    split_func,
    tmp_dir: Path,
) -> Dict[str, Tuple[List[str], List[int], List[float]]]:
    """将语料库切分、导出 CSV、读取为 (tag, rank, frequency) 序列。"""
    sub_corpora = split_func(corpus_data, split_map)
    series: Dict[str, Tuple[List[str], List[int], List[float]]] = {}
    for name, sub_data in sub_corpora.items():
        sub_json = tmp_dir / f"{name}_tagged.json"
        sub_csv = tmp_dir / f"{name}_fine_tags.csv"
        _save_json(sub_json, sub_data)
        _export_csv(sub_json, sub_csv)
        series[name] = _load_csv_distribution(sub_csv)
    return series


def _draw_grouped_bars(ax, categories: List[str], aligned: Dict[str, List[float]], colors: List[str]):
    """在 ax 上绘制分组柱状图。"""
    n_groups = len(categories)
    n_series = len(aligned)
    group_width = 0.75
    bar_width = group_width / n_series
    offsets = [i * bar_width - group_width / 2 + bar_width / 2
               for i in range(n_series)]

    for idx, (name, freqs) in enumerate(aligned.items()):
        x = [i + offsets[idx] for i in range(n_groups)]
        ax.bar(
            x,
            freqs,
            width=bar_width,
            color=colors[idx % len(colors)],
            edgecolor="black",
            linewidth=0.6,
            label=name,
        )


def plot_expert():
    """绘制专家库分组柱状图（OpenBLAS / BLIS / KleidiAI）。"""
    if not EXPERT_INPUT.exists():
        raise FileNotFoundError(f"Expert tagged corpus not found: {EXPERT_INPUT}")

    corpus_data = _load_json(EXPERT_INPUT)
    prefix_map = {
        "OpenBLAS": "openblas_",
        "BLIS": "blis_",
        "KleidiAI": "acl_kai_",
    }

    with tempfile.TemporaryDirectory(prefix="expert_long_tail_") as tmp:
        tmp_dir = Path(tmp)
        series = _export_sub_corpus_distributions(
            corpus_data, prefix_map, _split_corpus_by_prefix, tmp_dir
        )

    categories, aligned = _top_n_others(series, TOP_N)

    plt = _setup_matplotlib()
    fig, ax = plt.subplots(1, 1, figsize=(12, 4.0))

    colors = ["#0173B2", "#DE8F05", "#029E73"]
    _draw_grouped_bars(ax, categories, aligned, colors)
    _finalize_ax(ax, "Expert Corpus Fine-Tag Distribution", categories, show_ylabel=True)

    ax.legend(
        loc="upper right",
        frameon=True,
        edgecolor="black",
        fontsize=9,
    )

    fig.tight_layout(rect=[0, 0.02, 1, 0.95])
    output_path = OUTPUT_DIR / "expert_long_tail.png"
    fig.savefig(output_path, dpi=300, bbox_inches="tight")
    plt.close(fig)
    print(f"Saved {output_path}")


def plot_compiler():
    """绘制编译器语料 1×3 分组柱状图。"""
    config_order = ["O0", "O2_novec", "O2", "O3_fast_novec", "O3_fast"]
    config_labels = {
        "O0": "O0",
        "O2_novec": "O2 (novec)",
        "O2": "O2",
        "O3_fast_novec": "O3 fast (novec)",
        "O3_fast": "O3 fast",
    }

    compiler_data: Dict[str, Tuple[List[str], Dict[str, List[float]]]] = {}
    for compiler_name, input_path in COMPILER_INPUTS.items():
        if not input_path.exists():
            raise FileNotFoundError(f"Compiler tagged corpus not found: {input_path}")
        corpus_data = _load_json(input_path)
        suffix_map = {cfg: f"_{cfg}" for cfg in config_order}
        with tempfile.TemporaryDirectory(prefix=f"compiler_long_tail_{compiler_name}_") as tmp:
            tmp_dir = Path(tmp)
            series = _export_sub_corpus_distributions(
                corpus_data, suffix_map, _split_corpus_by_suffix, tmp_dir
            )
        categories, aligned = _top_n_others(series, TOP_N)
        # 按 config_order 排序 aligned
        ordered_aligned = {config_labels[cfg]: aligned[cfg] for cfg in config_order}
        compiler_data[compiler_name] = (categories, ordered_aligned)

    plt = _setup_matplotlib()
    fig, axes = plt.subplots(1, 3, figsize=(15, 4.0), sharey=True)

    handles, labels = [], []
    for ax, compiler_name in zip(axes, ["Apple Clang", "LLVM", "GCC"]):
        categories, aligned = compiler_data[compiler_name]
        _draw_grouped_bars(ax, categories, aligned, _COLOR_PALETTE)
        _finalize_ax(ax, compiler_name, categories, show_ylabel=(ax is axes[0]))

        # Collect legend handles from the first subplot only
        if not handles:
            handles, labels = ax.get_legend_handles_labels()

    # Shared legend below the subplots
    fig.legend(
        handles,
        labels,
        loc="lower center",
        ncol=len(labels),
        frameon=True,
        fancybox=False,
        edgecolor="black",
        fontsize=9,
        bbox_to_anchor=(0.5, -0.02),
    )

    fig.tight_layout(rect=[0, 0.07, 1, 0.96])
    output_path = OUTPUT_DIR / "compiler_long_tail.png"
    fig.savefig(output_path, dpi=300, bbox_inches="tight")
    plt.close(fig)
    print(f"Saved {output_path}")


def main():
    plot_expert()
    plot_compiler()


if __name__ == "__main__":
    main()
