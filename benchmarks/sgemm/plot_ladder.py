#!/usr/bin/env python3
"""Performance-ladder dumbbell chart across 8 implementations × 3 compilers.

Reads ``ladder.csv`` (produced by ``run_ladder.py``) and writes ``sgemm_ladder.png``.

Usage:
    python plot_ladder.py [ladder.csv] [-o sgemm_ladder.png]
"""

import argparse
import sys
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

# ---------------------------------------------------------------------------
# Data
# ---------------------------------------------------------------------------
IMPL_ORDER = [
    "l0a_polybench_naive",   "l0b_openblas_fallback",
    "l1a_netlib_axpy",       "l1b_blocked_no_pack",  "l1c_blocked_goto",
    "l2_blis_8x12_driver",
    "l3a_blocked_8x8",       "l3b_blocked_6x16",
    "reference_openblas",
]
IMPL_SHORT = {
    "l0a_polybench_naive":   "L0a", "l0b_openblas_fallback": "L0b",
    "l1a_netlib_axpy":       "L1a", "l1b_blocked_no_pack":   "L1b",
    "l1c_blocked_goto":      "L1c", "l2_blis_8x12_driver":   "L2",
    "l3a_blocked_8x8":       "L3a", "l3b_blocked_6x16":      "L3b",
    "reference_openblas":    "BLAS",
}
LEVELS = ["L0", "L0", "L1", "L1", "L1", "L2", "L3", "L3", "ref"]
LEVEL_COLOR = {"L0": "#878787", "L1": "#558EC3", "L2": "#459F48", "L3": "#DC6402",
               "ref": "#333333"}
LEVEL_ORDER = ["L0", "L1", "L2", "L3", "ref"]

COMPILER_LABEL = {
    "Apple Clang":              "Apple Clang",
    "LLVM 22":                  "LLVM 22",
    "LLVM 22 (-fno-vectorize)": "LLVM 22\n-fno-vec",
}
COMPILER_STYLE = {
    "Apple Clang":              dict(color="#0173B2", marker="o", ms=6, mew=1.0, mfc="white"),
    "LLVM 22":                  dict(color="#DE8F05", marker="D", ms=5, mew=1.0, mfc="white"),
    "LLVM 22 (-fno-vectorize)": dict(color="#029E73", marker="s", ms=5, mew=1.0, mfc="white"),
}
COMPILER_ORDER = ["Apple Clang", "LLVM 22", "LLVM 22 (-fno-vectorize)"]


def main():
    parser = argparse.ArgumentParser(description="Plot SGEMM performance ladder")
    parser.add_argument(
        "input", type=Path, nargs="?",
        default=Path(__file__).parent / "ladder.csv",
        help="Input CSV from run_ladder.py",
    )
    parser.add_argument(
        "-o", "--output", type=Path,
        default=Path(__file__).parent / "sgemm_ladder.png",
        help="Output PNG path",
    )
    args = parser.parse_args()

    if not args.input.exists():
        print(f"Input CSV not found: {args.input}", file=sys.stderr)
        sys.exit(1)

    df = pd.read_csv(args.input)

    # Pick the largest square M=N=K where all 8 implementations have data for
    # every compiler.  l3b_6x16 requires M%6==0 and N%16==0.
    best_size = None
    for size in sorted(df[df["M"] == df["N"]]["M"].unique(), reverse=True):
        sub = df[(df["M"] == size) & (df["N"] == size) & (df["K"] == size)]
        counts = sub.groupby("compiler_label")["impl"].nunique()
        if all(counts.get(cl, 0) == len(IMPL_ORDER) for cl in COMPILER_ORDER):
            best_size = size
            break

    if best_size is None:
        print("No size has all 8 implementations across all compilers.",
              file=sys.stderr)
        sys.exit(1)

    print(f"Using M=N=K={best_size} for the ladder chart", flush=True)
    df = df[(df["M"] == best_size) & (df["N"] == best_size) & (df["K"] == best_size)]
    chart_size = best_size

    gflops_lookup = {}
    for _, row in df.iterrows():
        gflops_lookup[(row["impl"], row["compiler_label"])] = row["gflops"]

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
    # Figure: dumbbell ladder
    # -------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(8.0, 4.5))

    n_impl = len(IMPL_ORDER)
    n_comp = len(COMPILER_ORDER)

    dumbbell_data = []
    for impl in IMPL_ORDER:
        trio = tuple(gflops_lookup.get((impl, cl), 0.0)
                      for cl in COMPILER_ORDER)
        dumbbell_data.append(trio)

    # Connecting lines (gray) across 3 compiler dots per impl
    for ii, trio in enumerate(dumbbell_data):
        xp = [ii + (ic - 1) * 0.2 for ic in range(n_comp)]
        ax.plot(xp, list(trio), color="#CCCCCC", linewidth=1.0,
                zorder=1, solid_capstyle="round")
        for x, y in zip(xp, trio):
            ax.plot([x, x], [0, y], color="#DDDDDD", linewidth=0.5,
                    alpha=0.5, zorder=0)

    # Compiler dots
    for ic, cl in enumerate(COMPILER_ORDER):
        style = COMPILER_STYLE[cl]
        x_vals = np.arange(n_impl) + (ic - 1) * 0.2
        y_vals = [trio[ic] for trio in dumbbell_data]
        ax.scatter(x_vals, y_vals, s=style["ms"] ** 2,
                   color=style["mfc"], edgecolor=style["color"],
                   linewidths=style["mew"], marker=style["marker"],
                   zorder=4, label=COMPILER_LABEL[cl].replace("\n", " "))

    # Compiler perturbation callout on L3a, L3b (indices 6, 7)
    for ii in [6, 7]:
        ac_val = dumbbell_data[ii][0]
        ll_val = dumbbell_data[ii][1]
        if ac_val > 0 and ll_val > 0 and abs(ac_val - ll_val) > 5:
            ax.annotate("", xy=(ii + 0.2, ac_val + 2),
                        xytext=(ii + 0.2, ll_val - 2),
                        arrowprops=dict(arrowstyle="<->", color="#DE8F05",
                                        lw=1.2),
                        zorder=5)

    # Level background bands
    lvl_bounds = [0, 2, 5, 6, 8, 9]
    for i, (x0, x1) in enumerate(zip(lvl_bounds[:-1], lvl_bounds[1:])):
        ax.axvspan(x0 - 0.5, x1 - 0.5,
                   facecolor=LEVEL_COLOR[LEVEL_ORDER[i]],
                   alpha=0.06, zorder=0)
        xm = (x0 + x1) / 2 - 0.5
        ax.text(xm, ax.get_ylim()[1] * 1.02, LEVEL_ORDER[i],
                ha="center", va="bottom", fontsize=9, fontweight="bold",
                color=LEVEL_COLOR[LEVEL_ORDER[i]])

    # Axes
    ax.set_xticks(range(n_impl))
    ax.set_xticklabels([IMPL_SHORT[impl] for impl in IMPL_ORDER],
                       rotation=30, ha="right", fontsize=8)
    ax.set_ylabel("GFLOPS")

    ymax = max(max(t) for t in dumbbell_data) * 1.15
    ax.set_ylim(0, ymax)

    ax.set_title(
        f"SGEMM Performance Ladder    M=N=K={chart_size}, Apple M4",
        fontsize=12, loc="left", pad=6,
    )

    # Compiler legend — upper-left, shifted down so it doesn't mask the L0 label
    ax.legend(loc="upper left", frameon=True, fancybox=False,
              edgecolor="black", fontsize=8,
              bbox_to_anchor=(0.04, 0.93))

    out = args.output
    fig.savefig(out, dpi=300, bbox_inches="tight")
    plt.close(fig)
    print(f"Saved to {out}")


if __name__ == "__main__":
    main()
