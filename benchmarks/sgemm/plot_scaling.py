#!/usr/bin/env python3
"""1×3 faceted scaling chart: one subplot per compiler, all implementations as lines.

Reads ``ladder.csv`` (produced by ``run_ladder.py``) and writes ``sgemm_scaling.png``.

Usage:
    python plot_scaling.py [ladder.csv] [-o sgemm_scaling.png]
"""

import argparse
import sys
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

# ---------------------------------------------------------------------------
# Per-implementation style
# ---------------------------------------------------------------------------
IMPL_ORDER = [
    "reference_openblas",   # reference first so it draws behind
    "l0a_polybench_naive",   "l0b_openblas_fallback",
    "l1a_netlib_axpy",       "l1b_blocked_no_pack",  "l1c_blocked_goto",
    "l2_blis_8x12_driver",
    "l3a_blocked_8x8",       "l3b_blocked_6x16",
]

IMPL_LABEL = {
    "reference_openblas":    "OpenBLAS (ref)",
    "l0a_polybench_naive":   "L0a  polybench naive",
    "l0b_openblas_fallback": "L0b  openblas fallback",
    "l1a_netlib_axpy":       "L1a  netlib axpy",
    "l1b_blocked_no_pack":   "L1b  blocked no-pack",
    "l1c_blocked_goto":      "L1c  blocked goto",
    "l2_blis_8x12_driver":   "L2   blis 8x12 driver",
    "l3a_blocked_8x8":       "L3a  blocked 8x8",
    "l3b_blocked_6x16":      "L3b  blocked 6x16",
}

IMPL_COLOR = {
    "reference_openblas":    "#000000",
    "l0a_polybench_naive":   "#B0B0B0",
    "l0b_openblas_fallback": "#808080",
    "l1a_netlib_axpy":       "#9ECAE1",
    "l1b_blocked_no_pack":   "#4292C6",
    "l1c_blocked_goto":      "#08519C",
    "l2_blis_8x12_driver":   "#4CAF50",
    "l3a_blocked_8x8":       "#EF6C00",
    "l3b_blocked_6x16":      "#B22222",
}

IMPL_MARKER = {
    "reference_openblas":    "",
    "l0a_polybench_naive":   "o",
    "l0b_openblas_fallback": "v",
    "l1a_netlib_axpy":       "s",
    "l1b_blocked_no_pack":   "D",
    "l1c_blocked_goto":      "^",
    "l2_blis_8x12_driver":   "p",
    "l3a_blocked_8x8":       "o",
    "l3b_blocked_6x16":      "s",
}

IMPL_LINEWIDTH = {
    "reference_openblas":    1.2,
    "l0a_polybench_naive":   0.9,
    "l0b_openblas_fallback": 0.7,
    "l1a_netlib_axpy":       1.0,
    "l1b_blocked_no_pack":   1.1,
    "l1c_blocked_goto":      1.2,
    "l2_blis_8x12_driver":   1.3,
    "l3a_blocked_8x8":       1.5,
    "l3b_blocked_6x16":      1.5,
}

IMPL_ZORDER = {
    "reference_openblas":    0,
    "l0a_polybench_naive":   1,  "l0b_openblas_fallback": 1,
    "l1a_netlib_axpy":       2,  "l1b_blocked_no_pack":   2,  "l1c_blocked_goto": 2,
    "l2_blis_8x12_driver":   3,
    "l3a_blocked_8x8":       4,  "l3b_blocked_6x16":      4,
}

IMPL_LEGEND_ORDER = [
    "reference_openblas",
    "l0a_polybench_naive", "l0b_openblas_fallback",
    "l1a_netlib_axpy", "l1b_blocked_no_pack", "l1c_blocked_goto",
    "l2_blis_8x12_driver",
    "l3a_blocked_8x8", "l3b_blocked_6x16",
]

COMPILERS = ["Apple Clang", "LLVM 22", "LLVM 22 (-fno-vectorize)"]
COMPILER_DISPLAY = ["Apple Clang", "LLVM 22", "LLVM 22\n-fno-vec"]


def main():
    parser = argparse.ArgumentParser(description="Plot SGEMM scaling across levels")
    parser.add_argument(
        "input", type=Path, nargs="?",
        default=Path(__file__).parent / "ladder.csv",
        help="Input CSV from run_ladder.py",
    )
    parser.add_argument(
        "-o", "--output", type=Path,
        default=Path(__file__).parent / "sgemm_scaling.png",
        help="Output PNG path",
    )
    args = parser.parse_args()

    if not args.input.exists():
        print(f"Input CSV not found: {args.input}", file=sys.stderr)
        sys.exit(1)

    df = pd.read_csv(args.input)
    df = df[df["M"] == df["N"]]
    df = df[df["M"] == df["K"]]

    # -------------------------------------------------------------------
    # Academic style — matches plot_compiler_comparison.py conventions
    # -------------------------------------------------------------------
    plt.rcParams.update({
        "font.family": "serif",
        "font.size": 10,
        "axes.labelsize": 11,
        "axes.titlesize": 12,
        "xtick.labelsize": 9,
        "ytick.labelsize": 9,
        "legend.fontsize": 8,
        "figure.dpi": 300,
        "savefig.dpi": 300,
        "axes.grid": True,
        "grid.linestyle": "--",
        "grid.alpha": 0.5,
        "grid.linewidth": 0.5,
    })

    # -------------------------------------------------------------------
    # Figure: 1×3 subplots
    # -------------------------------------------------------------------
    fig, axes = plt.subplots(1, 3, figsize=(11, 3.8), sharey=True, sharex=True)

    for ci, (comp_label, comp_display, ax) in enumerate(
            zip(COMPILERS, COMPILER_DISPLAY, axes)):

        comp_df = df[df["compiler_label"] == comp_label]

        for impl in IMPL_ORDER:
            impl_df = comp_df[comp_df["impl"] == impl].sort_values("M")
            if impl_df.empty:
                continue
            #ls = "--" if impl == "reference_openblas" else "-"
            ax.plot(
                impl_df["M"].values, impl_df["gflops"].values,
                color=IMPL_COLOR[impl],
                linestyle="-",
                linewidth=IMPL_LINEWIDTH[impl],
                marker=IMPL_MARKER[impl],
                markersize=5,
                markerfacecolor="white",
                markeredgewidth=1.2,
                zorder=IMPL_ZORDER[impl],
                alpha=0.7 if impl == "reference_openblas" else 1.0,
            )

        ax.set_xscale("log", base=2)
        ax.set_xticks([64, 128, 256, 512, 1024])
        ax.get_xaxis().set_major_formatter(plt.ScalarFormatter())
        ax.set_title(comp_display.replace("\n", " "), fontsize=11,
                     color="#333333", pad=4)

        if ci == 1:
            ax.set_xlabel("M = N = K")

    axes[0].set_ylabel("GFLOPS")
    ymax = df["gflops"].max() * 1.15
    axes[0].set_ylim(0, ymax)

    fig.suptitle("SGEMM Full Kernel Scaling    Apple M4",
                 fontsize=13, x=0.01, ha="left", y=0.98)

    # -------------------------------------------------------------------
    # Shared legend below the subplots — one entry per implementation
    # -------------------------------------------------------------------
    handles = []
    labels = []
    for impl in IMPL_LEGEND_ORDER:
        h = plt.Line2D(
            [0], [0],
            color=IMPL_COLOR[impl],
            linewidth=IMPL_LINEWIDTH[impl],
            marker=IMPL_MARKER[impl],
            markersize=5,
            markerfacecolor="white",
            markeredgewidth=1.2,
        )
        handles.append(h)
        labels.append(IMPL_LABEL[impl])

    fig.legend(
        handles, labels,
        loc="lower center",
        ncol=5,
        frameon=True,
        fancybox=False,
        edgecolor="black",
        fontsize=7,
        bbox_to_anchor=(0.5, -0.02),
        columnspacing=0.8,
        handlelength=2.0,
    )

    fig.tight_layout(rect=[0, 0.06, 1, 0.95])
    fig.savefig(args.output, dpi=300, bbox_inches="tight")
    print(f"Saved to {args.output}")


if __name__ == "__main__":
    main()
