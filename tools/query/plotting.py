#!/usr/bin/env python3
"""
tools/query/plotting.py
=======================
Tag 分布长尾图绘制。

生成 1x3 子图：
  - 左侧：coarse tag rank-count 图（纵轴 log，横轴为 tag 名）
  - 中间：second-level tag rank-count 图（纵轴 log，横轴为 tag 名，仅前 20 项）
  - 右侧：fine tag rank-count 图（纵轴 log，横轴为 tag 名，仅前 20 项）
"""

import math
from pathlib import Path
from typing import Dict, List

from .keywords import tag_distribution


_SECOND_LEVEL_LIMIT = 20
_FINE_TAG_LIMIT = 20


def _extract(rows: List[Dict[str, float]]) -> tuple[List[int], List[str], List[float]]:
    """从分布表中提取 rank、tag、frequency。"""
    ranks = [int(row["rank"]) for row in rows]
    tags = [str(row["tag"]) for row in rows]
    freqs = [float(row["frequency"]) for row in rows]
    return ranks, tags, freqs


def _draw_rank_count(
    ax,
    rows: List[Dict[str, float]],
    title: str,
    label_rotation: int = 45,
) -> None:
    """绘制 rank-count 图，纵轴为归一化频率的 log 刻度，标签显示为百分比。"""
    ranks, tags, freqs = _extract(rows)
    ax.plot(ranks, freqs, marker="o", linestyle="-", markersize=4)
    ax.set_xticks(ranks)
    ax.set_xticklabels(
        tags,
        rotation=label_rotation,
        ha="right" if label_rotation >= 45 else "center",
        fontsize=8,
    )
    ax.set_xlabel("Tag (ranked by frequency)")
    ax.set_ylabel("Frequency")
    ax.set_yscale("log")
    ax.set_title(title)

    # 纵轴以百分比形式显示；major 标整十倍，minor 在 2×、5× 处也显示百分比
    ax.yaxis.set_major_formatter(_PercentLogFormatter())
    ax.yaxis.set_minor_locator(_build_minor_locator())
    ax.yaxis.set_minor_formatter(_PercentMinorLogFormatter())
    ax.grid(True, which="major", linestyle="--", alpha=0.6)
    ax.grid(True, which="minor", linestyle=":", alpha=0.3)


def _percent_label(value: float) -> str:
    """将对数坐标上的频率值格式化为百分比字符串。"""
    pct = value * 100
    if pct >= 1:
        return f"{int(pct)}%"
    s = f"{pct:.2f}".rstrip("0").rstrip(".")
    return f"{s}%"


def _PercentLogFormatter():
    """返回将 log 刻度值格式化为百分比的 Formatter。"""
    import matplotlib.ticker as ticker
    return ticker.FuncFormatter(lambda x, _: _percent_label(x))


def _is_labeled_minor(value: float) -> bool:
    """判断 log 轴上的某个值是否属于 2× 或 5× 倍频，适合显示 minor 标签。"""
    if value <= 0:
        return False
    frac = math.log10(value) % 1.0
    return abs(frac - math.log10(2)) < 0.05 or abs(frac - math.log10(5)) < 0.05


def _PercentMinorLogFormatter():
    """返回仅在 2×、5× 倍频处显示百分比的 minor Formatter。"""
    import matplotlib.ticker as ticker
    return ticker.FuncFormatter(
        lambda x, _: _percent_label(x) if _is_labeled_minor(x) else ""
    )


def _build_minor_locator():
    """返回用于 log 纵轴的次要刻度定位器，增加参考线密度。"""
    import matplotlib.ticker as ticker
    return ticker.LogLocator(base=10.0, subs=list(range(2, 10)), numticks=12)


def plot_tag_distribution(
    corpus_data: Dict[str, Dict],
    output_path: str | Path,
    figsize: tuple[int, int] = (18, 6),
) -> None:
    """绘制 coarse / second-level / fine tag 的 rank-count 长尾分布 1x3 图。

    Parameters
    ----------
    corpus_data
        由 corpus_io.load_json 或 mark_corpus 生成的语料库。
    output_path
        输出图片路径，支持 matplotlib 支持的所有格式（png/pdf/svg 等）。
    figsize
        图像尺寸，默认 18x6 英寸。
    """
    try:
        import matplotlib.pyplot as plt
    except ImportError as exc:
        raise ImportError(
            "Plotting requires matplotlib. Install it with: pip install matplotlib"
        ) from exc

    coarse_rows = tag_distribution(corpus_data, field="coarse_tag")
    second_level_rows = tag_distribution(corpus_data, field="second_level")[:_SECOND_LEVEL_LIMIT]
    fine_rows = tag_distribution(corpus_data, field="fine_tag")[:_FINE_TAG_LIMIT]

    fig, axes = plt.subplots(1, 3, figsize=figsize)

    # coarse tag 数量少，45 度旋转即可
    _draw_rank_count(axes[0], coarse_rows, "Coarse tag rank-count", label_rotation=45)
    # second-level tag 名字长度适中，45 度旋转
    _draw_rank_count(
        axes[1],
        second_level_rows,
        f"Top {_SECOND_LEVEL_LIMIT} second-level tag rank-count",
        label_rotation=45,
    )
    # fine tag 数量多且名字长，60 度旋转避免重叠
    _draw_rank_count(
        axes[2],
        fine_rows,
        f"Top {_FINE_TAG_LIMIT} fine tag rank-count",
        label_rotation=60,
    )

    plt.tight_layout()
    output_path = Path(output_path)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    plt.savefig(output_path, dpi=300, bbox_inches="tight")
    plt.close(fig)
