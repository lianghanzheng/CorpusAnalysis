#!/usr/bin/env python3
"""Plot compiler comparison results from run_compiler_comparison.py output CSV.

Produces a publication-ready figure with a 2x3 layout:
  - Row 1: our_blocked_8x8 across OpenBLAS / BLIS / ACL
  - Row 2: our_blocked_6x16 across OpenBLAS / BLIS / ACL
Each subplot shows the linked BLAS baseline and the three compiler configurations.

Usage:
    python plot_compiler_comparison.py [results.csv] [-o plot.png]
"""

import argparse
import sys
from pathlib import Path

import matplotlib.pyplot as plt
import pandas as pd


def main():
    parser = argparse.ArgumentParser(description="Plot SGEMM compiler comparison")
    parser.add_argument(
        "input",
        type=Path,
        nargs="?",
        default=Path(__file__).parent / "compiler_comparison.csv",
        help="Input CSV from run_compiler_comparison.py",
    )
    parser.add_argument(
        "-o", "--output",
        type=Path,
        default=Path(__file__).parent / "compiler_comparison.png",
        help="Output PNG path",
    )
    args = parser.parse_args()

    if not args.input.exists():
        print(f"Input CSV not found: {args.input}", file=sys.stderr)
        sys.exit(1)

    df = pd.read_csv(args.input)
    if df.empty:
        print("Input CSV is empty", file=sys.stderr)
        sys.exit(1)

    df["size"] = df["M"]

    libraries = ["openblas", "blis", "acl"]
    impls = ["our_blocked_8x8", "our_blocked_6x16"]
    compilers = sorted(df["compiler_label"].unique())

    # Publication-friendly color palette.
    color_map = {
        "library_blas": "#000000",
        "Apple Clang": "#0173B2",
        "LLVM 22": "#DE8F05",
        "LLVM 22 (-fno-vectorize)": "#029E73",
    }
    fallback_colors = ["#0173B2", "#DE8F05", "#029E73", "#D55E00", "#CC78BC", "#F0E442"]
    for idx, comp in enumerate(compilers):
        if comp not in color_map:
            color_map[comp] = fallback_colors[idx % len(fallback_colors)]

    # Use a compact line style for the baseline, distinct markers for compilers.
    comp_marker = {"Apple Clang": "o", "LLVM 22": "s", "LLVM 22 (-fno-vectorize)": "^"}
    fallback_markers = ["o", "s", "^", "D", "v", "p"]
    for idx, comp in enumerate(compilers):
        if comp not in comp_marker:
            comp_marker[comp] = fallback_markers[idx % len(fallback_markers)]

    # Academic-friendly font settings.
    plt.rcParams.update({
        "font.family": "serif",
        "font.size": 10,
        "axes.labelsize": 11,
        "axes.titlesize": 12,
        "xtick.labelsize": 9,
        "ytick.labelsize": 9,
        "legend.fontsize": 9,
        "figure.dpi": 300,
        "savefig.dpi": 300,
        "axes.grid": True,
        "grid.linestyle": "--",
        "grid.alpha": 0.5,
        "grid.linewidth": 0.5,
    })

    fig, axes = plt.subplots(2, 3, figsize=(10, 6), sharex=True, sharey=True)
    fig.suptitle(
        "Single-core SGEMM Performance: Apple Clang vs. LLVM 22 (Apple M4)",
        fontsize=13,
        y=0.98,
    )

    lib_title = {"openblas": "OpenBLAS", "blis": "BLIS", "acl": "ACL"}
    impl_title = {"our_blocked_8x8": "8x8 blocked kernel", "our_blocked_6x16": "6x16 blocked kernel"}

    handles, labels = [], []
    for row_idx, impl in enumerate(impls):
        for col_idx, lib in enumerate(libraries):
            ax = axes[row_idx, col_idx]
            lib_df = df[(df["library"] == lib) & (df["impl"].isin([impl, "library_blas"]))]

            # Reference library BLAS baseline.
            ref = lib_df[lib_df["impl"] == "library_blas"].groupby("size")["gflops"].mean()
            if not ref.empty:
                (h,) = ax.plot(
                    ref.index, ref.values,
                    color=color_map["library_blas"], linestyle="-",
                    marker="", linewidth=1.5, alpha=0.7,
                    label="library BLAS",
                )
                if "library BLAS" not in labels:
                    handles.append(h)
                    labels.append("library BLAS")

            # Our kernel compiled with each compiler.
            for comp_label in compilers:
                sub = lib_df[(lib_df["impl"] == impl) & (lib_df["compiler_label"] == comp_label)]
                if sub.empty:
                    continue
                sub = sub.sort_values("size")
                (h,) = ax.plot(
                    sub["size"], sub["gflops"],
                    color=color_map[comp_label],
                    linestyle="-",
                    marker=comp_marker[comp_label],
                    markersize=5,
                    markerfacecolor="white",
                    markeredgewidth=1.2,
                    linewidth=1.4,
                    label=comp_label,
                )
                if comp_label not in labels:
                    handles.append(h)
                    labels.append(comp_label)

            ax.set_xscale("log", base=2)
            ax.set_xticks([64, 128, 256, 512, 1024])
            ax.get_xaxis().set_major_formatter(plt.ScalarFormatter())

            if row_idx == 0:
                ax.set_title(lib_title[lib])
            if col_idx == 0:
                ax.set_ylabel(f"{impl_title[impl]}\nGFLOPS")
            if row_idx == 1:
                ax.set_xlabel("M=N=K")

    # Shared legend below the subplots so it never overlaps data.
    fig.legend(
        handles, labels,
        loc="lower center",
        ncol=len(labels),
        frameon=True,
        fancybox=False,
        edgecolor="black",
        bbox_to_anchor=(0.5, -0.02),
    )

    fig.tight_layout(rect=[0, 0.06, 1, 0.95])
    fig.savefig(args.output, dpi=300, bbox_inches="tight")
    print(f"Plot saved to {args.output}")


if __name__ == "__main__":
    main()
