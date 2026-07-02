#!/usr/bin/env python3
"""Performance-ladder chart across 8 implementations × 15 compiler configs.

Reads ``ladder.csv`` (produced by ``run_ladder.py``) and writes ``sgemm_ladder.png``.

The figure is faceted by compiler: 3 subplots side-by-side, each showing the
5 optimization/vectorization configurations as dots per implementation.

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

COMPILER_ORDER = ["Apple Clang", "LLVM 22", "GCC 16"]

CONFIG_ORDER = ["O0", "O2_novec", "O3_fast_novec", "O2", "O3_fast"]
CONFIG_LABEL = {
    "O0":            "O0",
    "O2":            "O2",
    "O2_novec":      "O2 (novec)",
    "O3_fast":       "O3 fast",
    "O3_fast_novec": "O3 fast (novec)",
}
CONFIG_STYLE = {
    "O0":            {"color": "#999999", "marker": "o", "ms": 5, "mew": 1.0, "mfc": "white"},
    "O2":            {"color": "#56B4E9", "marker": "s", "ms": 5, "mew": 1.0, "mfc": "white"},
    "O2_novec":      {"color": "#0072B2", "marker": "D", "ms": 5, "mew": 1.0, "mfc": "white"},
    "O3_fast":       {"color": "#D55E00", "marker": "^", "ms": 5, "mew": 1.0, "mfc": "white"},
    "O3_fast_novec": {"color": "#009E73", "marker": "v", "ms": 5, "mew": 1.0, "mfc": "white"},
}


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

    # Pick the largest square M=N=K where every (compiler, config) pair has
    # data for all 9 implementations.
    best_size = None
    for size in sorted(df[df["M"] == df["N"]]["M"].unique(), reverse=True):
        sub = df[(df["M"] == size) & (df["N"] == size) & (df["K"] == size)]
        ok = True
        for comp in COMPILER_ORDER:
            for cfg in CONFIG_ORDER:
                impls = set(sub[(sub["compiler_label"] == comp) & (sub["config"] == cfg)]["impl"])
                if len(impls) != len(IMPL_ORDER):
                    ok = False
                    break
            if not ok:
                break
        if ok:
            best_size = size
            break

    if best_size is None:
        print("No size has all implementations across all compiler/config pairs.",
              file=sys.stderr)
        sys.exit(1)

    print(f"Using M=N=K={best_size} for the ladder chart", flush=True)
    df = df[(df["M"] == best_size) & (df["N"] == best_size) & (df["K"] == best_size)]
    chart_size = best_size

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
    # Figure: 1x3 compiler-faceted ladder
    # -------------------------------------------------------------------
    n_impl = len(IMPL_ORDER)
    n_cfg = len(CONFIG_ORDER)
    # Wider aspect ratio: each subplot has more horizontal room for the
    # 5 config dots; shorter overall height keeps the figure compact.
    fig, axes = plt.subplots(1, 3, figsize=(16.0, 4.2), sharey=True)

    all_gflops = []

    for ax, comp in zip(axes, COMPILER_ORDER):
        comp_df = df[df["compiler_label"] == comp]

        # Build lookup: (impl, config) -> gflops
        gflops_lookup = {}
        for _, row in comp_df.iterrows():
            gflops_lookup[(row["impl"], row["config"])] = row["gflops"]

        # Collect data per implementation
        dumbbell_data = []
        for impl in IMPL_ORDER:
            cfg_values = tuple(gflops_lookup.get((impl, cfg), 0.0)
                               for cfg in CONFIG_ORDER)
            dumbbell_data.append(cfg_values)
            all_gflops.extend([v for v in cfg_values if v > 0])

        # Connecting lines across the 5 config dots per implementation
        for ii, cfg_values in enumerate(dumbbell_data):
            xp = [ii + (ic - (n_cfg - 1) / 2) * 0.12 for ic in range(n_cfg)]
            ax.plot(xp, list(cfg_values), color="#CCCCCC", linewidth=1.0,
                    zorder=1, solid_capstyle="round")
            for x, y in zip(xp, cfg_values):
                ax.plot([x, x], [0, y], color="#DDDDDD", linewidth=0.5,
                        alpha=0.5, zorder=0)

        # Config dots
        for ic, cfg in enumerate(CONFIG_ORDER):
            style = CONFIG_STYLE[cfg]
            x_vals = np.arange(n_impl) + (ic - (n_cfg - 1) / 2) * 0.12
            y_vals = [cfg_values[ic] for cfg_values in dumbbell_data]
            ax.scatter(x_vals, y_vals, s=style["ms"] ** 2,
                       color=style["mfc"], edgecolor=style["color"],
                       linewidths=style["mew"], marker=style["marker"],
                       zorder=4, label=CONFIG_LABEL[cfg])

        # Level background bands
        lvl_bounds = [0, 2, 5, 6, 8, 9]
        for i, (x0, x1) in enumerate(zip(lvl_bounds[:-1], lvl_bounds[1:])):
            ax.axvspan(x0 - 0.5, x1 - 0.5,
                       facecolor=LEVEL_COLOR[LEVEL_ORDER[i]],
                       alpha=0.06, zorder=0)

        # Axes
        ax.set_xticks(range(n_impl))
        ax.set_xticklabels([IMPL_SHORT[impl] for impl in IMPL_ORDER],
                           rotation=30, ha="right", fontsize=8)
        # Centered subplot title with extra padding so it does not collide
        # with level labels placed inside the plotting area.
        ax.set_title(comp, fontsize=11, loc="center", pad=14)

    # Shared Y-axis label and limits
    axes[0].set_ylabel("GFLOPS")
    ymax = max(all_gflops) * 1.15 if all_gflops else 100
    axes[0].set_ylim(0, ymax)

    # Add level labels inside the leftmost subplot, just below the top spine,
    # so they cannot overlap the subplot title.
    lvl_bounds = [0, 2, 5, 6, 8, 9]
    ax0 = axes[0]
    for i, (x0, x1) in enumerate(zip(lvl_bounds[:-1], lvl_bounds[1:])):
        xm = (x0 + x1) / 2 - 0.5
        ax0.text(xm, ymax * 0.96, LEVEL_ORDER[i],
                 ha="center", va="top", fontsize=9, fontweight="bold",
                 color=LEVEL_COLOR[LEVEL_ORDER[i]],
                 bbox=dict(boxstyle="round,pad=0.25", facecolor="white",
                           edgecolor="none", alpha=0.75))

    # Global title — centered across the figure
    fig.suptitle(
        f"SGEMM Performance Ladder    M=N=K={chart_size}, Apple M4",
        fontsize=12, x=0.5, ha="center", y=0.98,
    )

    # Shared config legend below the subplots
    handles, labels = [], []
    for cfg in CONFIG_ORDER:
        style = CONFIG_STYLE[cfg]
        h = plt.Line2D(
            [0], [0],
            color=style["color"],
            marker=style["marker"],
            markersize=style["ms"],
            markerfacecolor=style["mfc"],
            markeredgewidth=style["mew"],
            linestyle="none",
        )
        handles.append(h)
        labels.append(CONFIG_LABEL[cfg])

    fig.legend(
        handles, labels,
        loc="lower center",
        ncol=n_cfg,
        frameon=True,
        fancybox=False,
        edgecolor="black",
        fontsize=8,
        bbox_to_anchor=(0.5, -0.02),
    )

    fig.tight_layout(rect=[0, 0.06, 1, 0.94])
    fig.savefig(args.output, dpi=300, bbox_inches="tight")
    plt.close(fig)
    print(f"Saved to {args.output}")


if __name__ == "__main__":
    main()
