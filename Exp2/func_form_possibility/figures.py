"""Publication-quality figure generation for form-function analysis."""

import csv
import sys
from collections import Counter, defaultdict
from pathlib import Path
from typing import Dict, List, Optional, Tuple

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.ticker as ticker
import numpy as np
from matplotlib.colors import LinearSegmentedColormap

sys.path.insert(0, str(Path(__file__).resolve().parent.parent.parent))

from tools.corpus_io import load_json

from .config import (
    CORPUS_COLORS,
    CORPUS_LABELS,
    OPT_LABELS,
    OPT_ORDER,
    OUTPUT_DIR,
    setup_matplotlib,
)
from .patterns import NGRAM_CONFIGS


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

def _load_csv(path: Path) -> List[Dict]:
    """Load a CSV as a list of ordered dicts."""
    with open(path, "r", encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def _finalize_ax(ax, title: str, show_ylabel: bool = True):
    """Apply consistent axis styling."""
    ax.set_title(title, fontsize=11)
    ax.grid(True, axis="y", linestyle="--", alpha=0.6)
    if show_ylabel:
        ax.set_ylabel("Percentage", fontsize=10)


def _save_fig(fig, out_dir: Path, basename: str, bbox_inches: str = "tight"):
    """Save figure as PNG and PDF."""
    for ext in ["png", "pdf"]:
        path = out_dir / f"{basename}.{ext}"
        fig.savefig(path, dpi=300, bbox_inches=bbox_inches, format=ext)
        print(f"Saved {path}")


def _percent_tick_label(y: float) -> str:
    """Format a probability as a percentage string for log axes."""
    pct = y * 100
    if pct == int(pct):
        return f"{int(pct)}%"
    return f"{pct:g}%"


def _setup_log_percent_yaxis(ax, top: float = 1.0):
    """Set y-axis to log scale with percentage labels."""
    ax.set_yscale("log")
    ticks = [1e-5, 1e-4, 1e-3, 1e-2, 1e-1]
    for t in [0.2, 0.5, 1.0]:
        if top >= t:
            ticks.append(t)
    ax.set_yticks([t for t in ticks if t <= top])
    ax.yaxis.set_major_formatter(
        ticker.FuncFormatter(lambda y, _: _percent_tick_label(y))
    )
    ax.set_ylim(bottom=1e-5, top=top)


# ---------------------------------------------------------------------------
# Figure 1: Main result (n=3 patterns)
# ---------------------------------------------------------------------------

def plot_main_result(summary_rows: List[Dict], out_dir: Path):
    """Grouped bar chart of n=3 functional patterns across all corpora."""
    plt = setup_matplotlib()
    fig, ax = plt.subplots(figsize=(10, 5))

    # Keep only n=3 rows and define display order
    patterns = [
        "COMPUTE_BURST",
        "LOAD_COMPUTE",
        "COMPUTE_STORE",
        "FULL_PIPELINE_SHORT",
        "DOUBLE_BUFFER_SLICE",
        "SPILL_RELOAD",
    ]
    row_map = {r["base_pattern"]: r for r in summary_rows if r["n"] == "3"}

    x = np.arange(len(patterns))
    width = 0.18
    corpora = ["expert", "llvm", "apple", "gcc"]
    offsets = np.linspace(-1.5, 1.5, len(corpora)) * width

    for idx, corpus in enumerate(corpora):
        probs = []
        for p in patterns:
            row = row_map.get(p)
            probs.append(float(row[f"P_{corpus}"]) if row else 0.0)
        ax.bar(
            x + offsets[idx],
            probs,
            width,
            label=CORPUS_LABELS[corpus],
            color=CORPUS_COLORS[corpus],
            edgecolor="black",
            linewidth=0.6,
        )

    ax.set_xticks(x)
    ax.set_xticklabels(patterns, rotation=30, ha="right", fontsize=8)
    _finalize_ax(ax, "Conditional Probability of Functional 3-gram Patterns")
    ax.legend(
        loc="upper right",
        frameon=True,
        edgecolor="black",
        fontsize=9,
    )
    _setup_log_percent_yaxis(ax, top=0.2)

    fig.tight_layout(rect=[0, 0.02, 1, 0.95])
    _save_fig(fig, out_dir, "fig1_main_result")
    plt.close(fig)


# ---------------------------------------------------------------------------
# Figure 2: Multi-scale comparison
# ---------------------------------------------------------------------------

def plot_multiscale(multiscale_rows: List[Dict], out_dir: Path):
    """Grouped bars for key patterns at n=3, 9, 11."""
    plt = setup_matplotlib()
    fig, axes = plt.subplots(1, 3, figsize=(12, 4), sharey=True)

    # One panel per base pattern
    panels = [
        ("COMPUTE_BURST", "COMPUTE_BURST"),
        ("FULL_PIPELINE", "FULL_PIPELINE / FULL_PIPELINE_LONG"),
        ("DOUBLE_BUFFER", "DOUBLE_BUFFER"),
    ]
    corpora = ["expert", "llvm", "apple", "gcc"]
    n_values = [3, 9, 11]
    width = 0.18
    offsets = np.linspace(-1.5, 1.5, len(corpora)) * width

    handles, labels = [], []
    legend_collected = False

    for ax, (base, title) in zip(axes, panels):
        # Map (n, corpus) -> probability
        prob_map = defaultdict(dict)
        for row in multiscale_rows:
            if row["opt_filter"] != "all":
                continue
            if row["base_pattern"].startswith(base):
                n = int(row["n"])
                for c in corpora:
                    prob_map[n][c] = float(row[f"P_{c}"])

        x = np.arange(len(n_values))
        for idx, corpus in enumerate(corpora):
            probs = [prob_map[n].get(corpus, 0.0) for n in n_values]
            bars = ax.bar(
                x + offsets[idx],
                probs,
                width,
                label=CORPUS_LABELS[corpus],
                color=CORPUS_COLORS[corpus],
                edgecolor="black",
                linewidth=0.6,
            )
            if not legend_collected:
                handles.append(bars[0])
                labels.append(CORPUS_LABELS[corpus])

        legend_collected = True

        ax.set_xticks(x)
        ax.set_xticklabels([f"n={n}" for n in n_values], fontsize=9)
        _finalize_ax(ax, title, show_ylabel=(ax is axes[0]))

    _setup_log_percent_yaxis(axes[0], top=0.5)

    fig.legend(
        handles,
        labels,
        loc="lower center",
        ncol=len(labels),
        frameon=True,
        edgecolor="black",
        fontsize=9,
        bbox_to_anchor=(0.5, -0.02),
    )

    fig.legend(
        handles,
        labels,
        loc="lower center",
        ncol=len(labels),
        frameon=True,
        edgecolor="black",
        fontsize=9,
        bbox_to_anchor=(0.5, -0.02),
    )
    fig.suptitle(
        "Multi-scale P(function | form) Comparison",
        fontsize=13,
        y=1.02,
    )
    fig.tight_layout(rect=[0, 0.07, 1, 0.98])
    _save_fig(fig, out_dir, "fig2_multiscale")
    plt.close(fig)


# ---------------------------------------------------------------------------
# Figure 3: Convergence by optimization level
# ---------------------------------------------------------------------------

def plot_convergence(convergence_rows: List[Dict], out_dir: Path):
    """Line plots showing P(pattern|form) vs optimization level per pattern."""
    plt = setup_matplotlib()

    # Select representative patterns for plotting
    target_patterns = [
        "COMPUTE_BURST",
        "LOAD_COMPUTE",
        "COMPUTE_STORE",
        "FULL_PIPELINE_SHORT",
        "DOUBLE_BUFFER_SLICE",
        "SPILL_RELOAD",
    ]

    n_plots = len(target_patterns)
    n_cols = 3
    n_rows = int(np.ceil(n_plots / n_cols))
    fig, axes = plt.subplots(n_rows, n_cols, figsize=(14, 10), squeeze=False)

    opt_idx = {opt: i for i, opt in enumerate(OPT_ORDER)}
    corpora = ["llvm", "apple", "gcc"]
    # Distinct marker per corpus, matching benchmarks/sgemm/L3 convention
    corpus_markers = {"llvm": "o", "apple": "s", "gcc": "^"}
    handles, labels = [], []

    for idx, pattern in enumerate(target_patterns):
        ax = axes[idx // n_cols][idx % n_cols]

        # Get expert reference (constant across opt levels)
        ref_rows = [r for r in convergence_rows
                    if r["base_pattern"] == pattern and r["n"] == "3"]
        if not ref_rows:
            continue
        p_expert = float(ref_rows[0]["P_expert"])
        (h,) = ax.plot(
            [],
            [],
            color=CORPUS_COLORS["expert"],
            linestyle="--",
            linewidth=1.5,
            label=CORPUS_LABELS["expert"],
        )
        ax.axhline(
            y=p_expert,
            color=CORPUS_COLORS["expert"],
            linestyle="--",
            linewidth=1.5,
        )
        if CORPUS_LABELS["expert"] not in labels:
            handles.append(h)
            labels.append(CORPUS_LABELS["expert"])

        # Plot each compiler
        for corpus in corpora:
            rows = [r for r in ref_rows if r["corpus"] == corpus]
            rows.sort(key=lambda r: opt_idx[r["opt_level"]])
            xs = [opt_idx[r["opt_level"]] for r in rows]
            ys = [float(r["P"]) for r in rows]
            (h,) = ax.plot(
                xs,
                ys,
                color=CORPUS_COLORS[corpus],
                linestyle="-",
                marker=corpus_markers[corpus],
                markersize=5,
                markerfacecolor="white",
                markeredgewidth=1.2,
                linewidth=1.4,
                label=CORPUS_LABELS[corpus],
            )
            if CORPUS_LABELS[corpus] not in labels:
                handles.append(h)
                labels.append(CORPUS_LABELS[corpus])

        ax.set_xticks(range(len(OPT_ORDER)))
        ax.set_xticklabels(
            [OPT_LABELS[o] for o in OPT_ORDER],
            rotation=30,
            ha="right",
            fontsize=7,
        )
        _finalize_ax(ax, pattern)
        ax.yaxis.set_major_formatter(
            ticker.FuncFormatter(lambda y, _: _percent_tick_label(y))
        )
        ax.set_ylim(bottom=0)

    # Hide unused subplots
    for idx in range(n_plots, n_rows * n_cols):
        axes[idx // n_cols][idx % n_cols].set_visible(False)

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

    fig.suptitle(
        "Convergence of P(function | form) by Optimization Level\n"
        "(Dashed line = expert reference)",
        fontsize=13,
        y=1.01,
    )
    fig.tight_layout(rect=[0, 0.06, 1, 0.97])
    _save_fig(fig, out_dir, "fig3_convergence")
    plt.close(fig)


# ---------------------------------------------------------------------------
# Figure 4: Heatmap of top functional n-grams per form
# ---------------------------------------------------------------------------

def _per_form_3grams(corpus_data: Dict) -> Dict[str, Counter]:
    """Extract 3-gram counts grouped by center fine_tag."""
    per_form = defaultdict(Counter)
    for fname, file_data in corpus_data.items():
        for func_name, seq in file_data.get("functions", {}).items():
            if len(seq) < 3:
                continue
            tags = [mi.fine_tag for mi in seq]
            for i in range(len(tags) - 2):
                triple = (tags[i], tags[i + 1], tags[i + 2])
                center = triple[1]
                per_form[center][triple] += 1
    return dict(per_form)


def plot_heatmap(corpora: Dict[str, Dict], out_dir: Path):
    """2x2 heatmap grid: expert vs each compiler for named 3-gram patterns."""
    plt = setup_matplotlib()

    key_forms = [
        "ARITH.VEC.FP",
        "MEM.LD.VEC",
        "MEM.ST.VEC",
        "MEM.LD.SCALAR",
        "CMP.INT",
    ]

    per_forms = {name: _per_form_3grams(data) for name, data in corpora.items()}

    # Compiler average distribution (sum counts, then normalize per form)
    compiler_pf = defaultdict(Counter)
    for name in ["llvm", "apple", "gcc"]:
        for form, counter in per_forms[name].items():
            compiler_pf[form].update(counter)

    # Only keep forms with enough data in expert and across compilers
    forms_with_data = []
    for form in key_forms:
        e_total = sum(per_forms["expert"].get(form, Counter()).values())
        c_total = sum(compiler_pf.get(form, Counter()).values())
        if e_total >= 50 and c_total >= 50:
            forms_with_data.append(form)

    if not forms_with_data:
        print("Insufficient data for heatmap")
        return

    # Named n=3 patterns of interest (exclude LOOP_INC and patterns whose
    # center form was filtered out for lack of data).
    patterns = [
        p for p in NGRAM_CONFIGS[3]["patterns"]
        if p["name"] != "LOOP_INC" and p["form"] in forms_with_data
    ]

    if not patterns:
        print("Insufficient data for heatmap")
        return

    # Order columns by center form, then by definition order within each form
    form_order = {form: i for i, form in enumerate(forms_with_data)}
    ordered_patterns = sorted(
        patterns,
        key=lambda p: (form_order[p["form"]], patterns.index(p)),
    )

    panels = [
        ("Expert", per_forms["expert"]),
        ("LLVM", per_forms["llvm"]),
        ("Apple", per_forms["apple"]),
        ("GCC", per_forms["gcc"]),
    ]

    matrices = []
    vmax_global = 0.0

    for title, pf in panels:
        matrix = np.zeros((len(forms_with_data), len(ordered_patterns)))
        for j, pattern in enumerate(ordered_patterns):
            for i, form in enumerate(forms_with_data):
                form_counter = pf.get(form, Counter())
                total = sum(form_counter.values())
                if total == 0:
                    continue
                count = sum(
                    cnt for triple, cnt in form_counter.items()
                    if pattern["pred"](triple)
                )
                matrix[i, j] = count / total
        matrices.append(matrix)
        vmax_global = max(vmax_global, matrix.max())

    vmax = max(0.3, np.ceil(vmax_global * 10) / 10)

    # Publication-friendly sequential colormap: white at 0, then red sequence
    cmap = LinearSegmentedColormap.from_list(
        "pub_reds",
        ["#ffffff", "#fff5f0", "#fee0d2", "#fcbba1", "#fc9272",
         "#fb6a4a", "#ef3b2c", "#cb181d", "#a50f15", "#67000d"],
    )

    fig, axes = plt.subplots(2, 2, figsize=(10, 8.5), sharey=True, sharex=True)

    im = None
    for ax_idx, ((title, pf), ax) in enumerate(zip(panels, axes.flat)):
        matrix = matrices[ax_idx]
        im = ax.imshow(
            matrix,
            cmap=cmap,
            aspect="auto",
            vmin=0,
            vmax=vmax,
        )

        # Cell borders via minor ticks
        ax.set_xticks(np.arange(len(ordered_patterns) + 1) - 0.5, minor=True)
        ax.set_yticks(np.arange(len(forms_with_data) + 1) - 0.5, minor=True)
        ax.grid(which="minor", color="lightgray", linestyle="-", linewidth=0.5)
        ax.tick_params(which="minor", size=0)

        # Pattern names on the x-axis
        col_labels = [p["name"] for p in ordered_patterns]
        ax.set_xticks(range(len(ordered_patterns)))
        ax.set_xticklabels(
            col_labels,
            fontsize=8,
            rotation=45,
            ha="right",
            rotation_mode="anchor",
        )
        ax.set_yticks(range(len(forms_with_data)))
        ax.set_yticklabels(forms_with_data, fontsize=9)
        ax.set_title(title, fontsize=11, pad=10)

        # Panel labels (a) / (b) / (c) / (d)
        panel_label = f"({chr(ord('a') + ax_idx)})"
        ax.text(
            -0.15,
            1.05,
            panel_label,
            transform=ax.transAxes,
            fontsize=12,
            fontweight="bold",
            va="top",
            ha="right",
        )

        # Annotate non-empty cells
        for i in range(len(forms_with_data)):
            for j in range(len(ordered_patterns)):
                val = matrix[i, j]
                if val > 0.005:
                    ax.text(
                        j,
                        i,
                        f"{val*100:.0f}%",
                        ha="center",
                        va="center",
                        fontsize=8,
                        fontweight="bold",
                        color="white" if val > 0.10 else "black",
                    )

    # Shared y-axis label on the left column
    axes[0, 0].set_ylabel("Center form", fontsize=10)
    axes[1, 0].set_ylabel("Center form", fontsize=10)

    # Shared colorbar on the right side of the figure
    cbar = fig.colorbar(
        im,
        ax=axes,
        orientation="vertical",
        fraction=0.02,
        pad=0.02,
    )
    cbar.set_label("Percentage", fontsize=10)
    cbar.ax.set_yticks(np.arange(0, vmax + 0.001, 0.1))
    cbar.ax.yaxis.set_major_formatter(
        ticker.FuncFormatter(lambda y, _: _percent_tick_label(y))
    )
    cbar.ax.tick_params(labelsize=8)

    fig.suptitle(
        "Functional 3-gram Pattern Distributions by Center Form",
        fontsize=12,
        y=1.02,
    )
    fig.subplots_adjust(left=0.11, right=0.88, bottom=0.16, top=0.92, wspace=0.15, hspace=0.20)
    _save_fig(fig, out_dir, "fig4_heatmap")
    plt.close(fig)


# ---------------------------------------------------------------------------
# Orchestration
# ---------------------------------------------------------------------------

def generate_all_figures(
    corpora: Optional[Dict[str, Dict]] = None,
    out_dir: Optional[Path] = None,
):
    """Generate all figures."""
    if out_dir is None:
        out_dir = OUTPUT_DIR
    out_dir.mkdir(parents=True, exist_ok=True)

    if corpora is None:
        from .data_io import load_corpora

        corpora = load_corpora()

    summary_rows = _load_csv(out_dir / "form_function_summary.csv")
    multiscale_rows = _load_csv(out_dir / "multiscale_summary.csv")
    convergence_rows = _load_csv(out_dir / "convergence_summary.csv")

    plot_main_result(summary_rows, out_dir)
    plot_multiscale(multiscale_rows, out_dir)
    plot_convergence(convergence_rows, out_dir)
    plot_heatmap(corpora, out_dir)


if __name__ == "__main__":
    generate_all_figures()
