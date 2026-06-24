#!/usr/bin/env python3
"""Summarize single-core SGEMM benchmark results.

Reads the CSV files produced by bench_sgemm.c and prints a comparison table
plus an optional matplotlib plot.
"""

import csv
from pathlib import Path
from collections import defaultdict

try:
    import matplotlib.pyplot as plt
    HAVE_MPL = True
except Exception:
    HAVE_MPL = False

RESULTS_DIR = Path(__file__).parent


def parse_file(path):
    rows = []
    with open(path) as f:
        reader = csv.DictReader(f)
        for r in reader:
            if r.get("status") != "ok":
                continue
            rows.append({
                "impl": r["implementation"],
                "M": int(r["M"]),
                "N": int(r["N"]),
                "K": int(r["K"]),
                "iters": int(r["iters"]),
                "sec": float(r["sec"]),
                "gflops": float(r["gflops"]),
            })
    return rows


def main():
    data = {}
    for lib, filename in [
        ("OpenBLAS", "results_openblas.txt"),
        ("BLIS", "results_blis.txt"),
        ("ACL", "results_acl.txt"),
    ]:
        path = RESULTS_DIR / filename
        if path.exists():
            data[lib] = parse_file(path)
        else:
            print(f"Warning: {path} not found")

    if not data:
        print("No result files found.")
        return

    sizes = sorted({r["M"] for rows in data.values() for r in rows})

    summary = defaultdict(lambda: defaultdict(dict))
    for lib, rows in data.items():
        for r in rows:
            summary[lib][r["M"]][r["impl"]] = r["gflops"]

    print("\n# Single-core SGEMM GFLOPS summary on Apple M4\n")
    print(f"{'Size':>6} | {'Library':>12} | {'Lib GFLOPS':>12} | {'our_8x8':>10} | {'our_6x16':>10} | {'8x8/Lib':>8} | {'6x16/Lib':>8}")
    print("-" * 90)

    ratios_8x8 = []
    ratios_6x16 = []
    for lib in data.keys():
        for size in sizes:
            lib_gflops = summary[lib][size].get("library_blas", float("nan"))
            our_8x8 = summary[lib][size].get("our_blocked_8x8", float("nan"))
            our_6x16 = summary[lib][size].get("our_blocked_6x16", float("nan"))
            r8 = our_8x8 / lib_gflops if lib_gflops and not (lib_gflops != lib_gflops) else float("nan")
            r6 = our_6x16 / lib_gflops if lib_gflops and not (lib_gflops != lib_gflops) else float("nan")
            ratios_8x8.append(r8)
            ratios_6x16.append(r6)
            print(f"{size:>6} | {lib:>12} | {lib_gflops:>12.2f} | {our_8x8:>10.2f} | {our_6x16:>10.2f} | {r8:>8.2%} | {r6:>8.2%}")

    valid_r8 = [r for r in ratios_8x8 if r == r]
    valid_r6 = [r for r in ratios_6x16 if r == r]
    print("-" * 90)
    print(f"{'Avg':>6} | {'(all libs)':>12} | {'':>12} | {'':>10} | {'':>10} | {sum(valid_r8)/len(valid_r8):>8.2%} | {sum(valid_r6)/len(valid_r6):>8.2%}")

    if HAVE_MPL:
        fig, ax = plt.subplots(figsize=(10, 6))
        colors = {"OpenBLAS": "C0", "BLIS": "C1", "ACL": "C2"}
        for lib in data.keys():
            lib_gflops = [summary[lib][size].get("library_blas", float("nan")) for size in sizes]
            our_8x8 = [summary[lib][size].get("our_blocked_8x8", float("nan")) for size in sizes]
            our_6x16 = [summary[lib][size].get("our_blocked_6x16", float("nan")) for size in sizes]
            ax.plot(sizes, lib_gflops, color=colors[lib], linestyle="-", marker="o", label=f"{lib}")
            ax.plot(sizes, our_8x8, color=colors[lib], linestyle="--", marker="s", label=f"our_8x8 vs {lib}")
            ax.plot(sizes, our_6x16, color=colors[lib], linestyle=":", marker="^", label=f"our_6x16 vs {lib}")
        ax.set_xlabel("M=N=K")
        ax.set_ylabel("GFLOPS")
        ax.set_title("Single-core SGEMM on Apple M4")
        ax.legend(fontsize=7, ncol=2)
        ax.grid(True, which="both", ls="--", alpha=0.5)
        fig.tight_layout()
        plot_path = RESULTS_DIR / "sgemm_perf_comparison.png"
        fig.savefig(plot_path, dpi=150)
        print(f"\nPlot saved to {plot_path}")


if __name__ == "__main__":
    main()
