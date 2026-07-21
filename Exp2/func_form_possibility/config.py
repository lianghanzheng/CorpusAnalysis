"""Shared configuration for Exp2 form-function analysis."""

from pathlib import Path

# ---------------------------------------------------------------------------
# Paths
# ---------------------------------------------------------------------------
REPO_ROOT = Path(__file__).resolve().parent.parent.parent
ANNOTATED_DIR = REPO_ROOT / "annoted_corpus"
OUTPUT_DIR = Path(__file__).resolve().parent / "output"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

CORPUS_PATHS = {
    "expert": ANNOTATED_DIR / "expert_tagged.json",
    "llvm": ANNOTATED_DIR / "llvm_tagged.json",
    "apple": ANNOTATED_DIR / "apple_tagged.json",
    "gcc": ANNOTATED_DIR / "gcc_tagged.json",
}

# ---------------------------------------------------------------------------
# Optimization levels (compiler filename suffixes)
# ---------------------------------------------------------------------------
OPT_ORDER = ["O0", "O2_novec", "O3_fast_novec", "O2", "O3_fast"]
OPT_LABELS = {
    "O0": "O0",
    "O2_novec": "O2 (novec)",
    "O3_fast_novec": "O3 fast (novec)",
    "O2": "O2",
    "O3_fast": "O3 fast",
}

# ---------------------------------------------------------------------------
# Visualization style (aligned with Exp2/corpus_long_tail/plot_long_tail.py)
# ---------------------------------------------------------------------------
CORPUS_COLORS = {
    "expert": "#2C3E50",
    "llvm": "#0173B2",
    "apple": "#DE8F05",
    "gcc": "#029E73",
}

CORPUS_LABELS = {
    "expert": "Expert",
    "llvm": "LLVM",
    "apple": "Apple",
    "gcc": "GCC",
}

COLOR_PALETTE = [
    "#0173B2",  # blue
    "#DE8F05",  # orange
    "#029E73",  # green
    "#D55E00",  # red-orange
    "#CC78BC",  # purple
    "#999999",  # gray
]


def setup_matplotlib():
    """Apply publication-ready matplotlib rcParams."""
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
