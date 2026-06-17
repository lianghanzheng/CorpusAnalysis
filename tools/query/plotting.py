#!/usr/bin/env python3
"""
tools/query/plotting.py
=======================
Tag 分布长尾图绘制。

生成 1x2 子图：
  - 左侧：coarse tag rank-count 图（纵轴 log，横轴为 tag 名）
  - 右侧：fine tag rank-count 图（纵轴 log，横轴为 tag 名，仅前 20 项）
"""

from pathlib import Path
from typing import Dict, List

from .keywords import tag_distribution


_FINE_TAG_LIMIT = 20


def _extract(rows: List[Dict[str, float]]) -> tuple[List[int], List[str], List[int]]:
    """从分布表中提取 rank、tag、count。"""
    ranks = [int(row["rank"]) for row in rows]
    tags = [str(row["tag"]) for row in rows]
    counts = [int(row["count"]) for row in rows]
    return ranks, tags, counts


def _draw_rank_count(
    ax,
    rows: List[Dict[str, float]],
    title: str,
    label_rotation: int = 45,
) -> None:
    """绘制 rank-count 图，纵轴 log，横轴显示 tag 名并旋转。"""
    ranks, tags, counts = _extract(rows)
    ax.plot(ranks, counts, marker="o", linestyle="-", markersize=4)
    ax.set_xticks(ranks)
    ax.set_xticklabels(
        tags,
        rotation=label_rotation,
        ha="right" if label_rotation >= 45 else "center",
        fontsize=8,
    )
    ax.set_xlabel("Tag (ranked by count)")
    ax.set_ylabel("Count (log)")
    ax.set_yscale("log")
    ax.set_title(title)
    ax.grid(True, which="both", linestyle="--", alpha=0.5)


def plot_tag_distribution(
    corpus_data: Dict[str, Dict],
    output_path: str | Path,
    figsize: tuple[int, int] = (14, 6),
) -> None:
    """绘制 coarse / fine tag 的 rank-count 长尾分布 1x2 图。

    Parameters
    ----------
    corpus_data
        由 corpus_io.load_json 或 mark_corpus 生成的语料库。
    output_path
        输出图片路径，支持 matplotlib 支持的所有格式（png/pdf/svg 等）。
    figsize
        图像尺寸，默认 14x6 英寸。
    """
    try:
        import matplotlib.pyplot as plt
    except ImportError as exc:
        raise ImportError(
            "Plotting requires matplotlib. Install it with: pip install matplotlib"
        ) from exc

    coarse_rows = tag_distribution(corpus_data, field="coarse_tag")
    fine_rows = tag_distribution(corpus_data, field="fine_tag")[:_FINE_TAG_LIMIT]

    fig, axes = plt.subplots(1, 2, figsize=figsize)

    # coarse tag 数量少，45 度旋转即可
    _draw_rank_count(axes[0], coarse_rows, "Coarse tag rank-count", label_rotation=45)
    # fine tag 数量多且名字长，90 度旋转避免重叠
    _draw_rank_count(axes[1], fine_rows, f"Top {_FINE_TAG_LIMIT} fine tag rank-count", label_rotation=45)

    plt.tight_layout()
    output_path = Path(output_path)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    plt.savefig(output_path, dpi=300, bbox_inches="tight")
    plt.close(fig)
