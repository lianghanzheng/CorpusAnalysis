#!/usr/bin/env python3
"""
Exp1/plot_normalized.py
=======================
读取 transition_summary 系列 CSV，将各编译器分组指标以 expert 为基线做归一化，
生成柱状图：expert = 1.0（垂直虚线），其余分组以水平条形显示相对值。

输出：Exp1/normalized_comparison.png
"""

import csv
from pathlib import Path

import matplotlib.pyplot as plt


def load_rows(csv_path: Path) -> list[dict]:
    with open(csv_path, encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def collect_data(exp_dir: Path) -> dict[str, dict[str, float]]:
    """汇总所有可用分组的指标。"""
    data: dict[str, dict[str, float]] = {}

    # 原始三语料库
    for row in load_rows(exp_dir / "transition_summary.csv"):
        data[row["corpus"]] = {
            "coarse_arith_mem_any_rate": float(row["coarse_arith_mem_any_rate"]),
            "fine_vecfp_ld_any_rate": float(row["fine_vecfp_ld_any_rate"]),
            "second_vec_ld_any_rate": float(row["second_vec_ld_any_rate"]),
        }

    # 按边界条件细化（不含 expert，避免覆盖）
    for row in load_rows(exp_dir / "transition_summary_by_bound.csv"):
        if row["corpus"] == "expert":
            continue
        data[row["corpus"]] = {
            "coarse_arith_mem_any_rate": float(row["coarse_arith_mem_any_rate"]),
            "fine_vecfp_ld_any_rate": float(row["fine_vecfp_ld_any_rate"]),
            "second_vec_ld_any_rate": float(row["second_vec_ld_any_rate"]),
        }

    # O3+ 细化
    for row in load_rows(exp_dir / "transition_summary_o3plus.csv"):
        if row["corpus"] == "expert":
            continue
        data[row["corpus"]] = {
            "coarse_arith_mem_any_rate": float(row["coarse_arith_mem_any_rate"]),
            "fine_vecfp_ld_any_rate": float(row["fine_vecfp_ld_any_rate"]),
            "second_vec_ld_any_rate": float(row["second_vec_ld_any_rate"]),
        }

    return data


def main() -> int:
    exp_dir = Path(__file__).resolve().parent
    data = collect_data(exp_dir)

    if "expert" not in data:
        print("Error: expert row not found in summaries.", file=__import__("sys").stderr)
        return 1

    expert = data.pop("expert")

    # 定义绘图顺序与显示标签
    order = [
        "llvm",
        "llvm_fixed_constK",
        "llvm_fixed_constK_o3plus",
        "llvm_fixed_varK",
        "llvm_fixed_varK_o3plus",
        "llvm_variable",
        "llvm_variable_o3plus",
        "apple",
        "apple_fixed_constK",
        "apple_fixed_constK_o3plus",
        "apple_fixed_varK",
        "apple_fixed_varK_o3plus",
        "apple_variable",
        "apple_variable_o3plus",
    ]

    labels = [
        "llvm (full)",
        "llvm fc",
        "llvm fc O3+",
        "llvm fv",
        "llvm fv O3+",
        "llvm var",
        "llvm var O3+",
        "apple (full)",
        "apple fc",
        "apple fc O3+",
        "apple fv",
        "apple fv O3+",
        "apple var",
        "apple var O3+",
    ]

    metrics = [
        ("coarse_arith_mem_any_rate", "coarse ARITH↔MEM"),
        ("fine_vecfp_ld_any_rate", "fine ARITH.VEC.FP ↔ MEM-LD"),
        ("second_vec_ld_any_rate", "second-level ARITH.VEC ↔ MEM-LD"),
    ]

    fig, axes = plt.subplots(1, 3, figsize=(16, 7), sharey=True)
    fig.suptitle("Compute-to-load transition density normalized by expert", fontsize=14, fontweight="bold")

    for ax, (metric_key, metric_label) in zip(axes, metrics):
        values = [data[g][metric_key] / expert[metric_key] for g in order]

        colors = []
        hatches = []
        for g in order:
            if g.startswith("llvm"):
                colors.append("#4C78A8")
            else:
                colors.append("#F58518")
            hatches.append("///" if "_o3plus" in g else "")

        y_positions = range(len(order))
        bars = ax.barh(
            y_positions,
            values,
            color=colors,
            hatch=hatches,
            edgecolor="black",
            linewidth=0.5,
            height=0.7,
        )

        # expert 基线
        ax.axvline(x=1.0, color="black", linestyle="--", linewidth=1.5, label="expert baseline")

        ax.set_yticks(y_positions)
        ax.set_yticklabels(labels, fontsize=9)
        ax.invert_yaxis()
        ax.set_xlabel("relative density (expert = 1.0)", fontsize=10)
        ax.set_title(metric_label, fontsize=11, fontweight="bold")
        ax.set_xlim(0, max(max(values) * 1.15, 1.2))
        ax.grid(axis="x", linestyle=":", alpha=0.6)

        # 在条形末端标注数值
        for bar, val in zip(bars, values):
            ax.text(
                val + 0.02,
                bar.get_y() + bar.get_height() / 2,
                f"{val:.2f}",
                va="center",
                ha="left",
                fontsize=7,
            )

    # 图例
    from matplotlib.patches import Patch
    legend_elements = [
        Patch(facecolor="#4C78A8", edgecolor="black", label="LLVM"),
        Patch(facecolor="#F58518", edgecolor="black", label="Apple"),
        Patch(facecolor="gray", edgecolor="black", hatch="///", label="O3+"),
        plt.Line2D([0], [0], color="black", linestyle="--", label="expert baseline"),
    ]
    fig.legend(handles=legend_elements, loc="lower center", ncol=4, bbox_to_anchor=(0.5, -0.02))

    plt.tight_layout(rect=[0, 0.05, 1, 0.95])
    out_path = exp_dir / "normalized_comparison.png"
    plt.savefig(out_path, dpi=300, bbox_inches="tight")
    print(f"Wrote plot to {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
