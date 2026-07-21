"""Core P(function | form) analysis and statistical testing."""

import csv
import sys
from collections import Counter, defaultdict
from pathlib import Path
from typing import Dict, List, Optional

import numpy as np
from scipy.stats import fisher_exact

sys.path.insert(0, str(Path(__file__).resolve().parent.parent.parent))

from tools.corpus_io import load_json

from .config import CORPUS_PATHS, OPT_ORDER
from .data_io import load_corpora, load_compiler_by_opt
from .patterns import NGRAM_CONFIGS


def extract_ngrams_by_center(
    corpus_data: Dict,
    n: int,
    center_idx: int,
    opt_filter: Optional[str] = None,
) -> Dict[str, Counter]:
    """Extract n-grams grouped by center fine_tag.

    Parameters
    ----------
    corpus_data : dict
        Output of tools.corpus_io.load_json.
    n : int
        n-gram size.
    center_idx : int
        Index of the center instruction in the n-gram tuple.
    opt_filter : str, optional
        If given, only include files whose names contain this optimization
        suffix (used for compiler sub-corpora).

    Returns
    -------
    {center_form: Counter({ngram_tuple: count})}
    """
    per_form = defaultdict(Counter)

    for fname, file_data in corpus_data.items():
        if opt_filter is not None and opt_filter not in fname:
            continue

        for func_name, seq in file_data.get("functions", {}).items():
            if len(seq) < n:
                continue
            tags = [mi.fine_tag for mi in seq]
            for i in range(len(tags) - n + 1):
                ngram = tuple(tags[i : i + n])
                center = ngram[center_idx]
                per_form[center][ngram] += 1

    return dict(per_form)


def compute_pattern_stats(
    per_form: Dict[str, Counter],
    pattern: Dict,
) -> Dict:
    """Compute count and probability for a single pattern given per-form data."""
    target_form = pattern["form"]
    pattern_count = 0
    form_total = 0

    for form, counter in per_form.items():
        form_total += sum(counter.values())
        if form == target_form:
            for ngram, count in counter.items():
                if pattern["pred"](ngram):
                    pattern_count += count

    prob = pattern_count / form_total if form_total > 0 else 0.0
    return {
        "count": pattern_count,
        "total": form_total,
        "prob": prob,
    }


def _stats_for_pattern_and_corpus(
    per_form: Dict[str, Counter],
    pattern: Dict,
) -> Dict:
    """Alias for compute_pattern_stats returning canonical keys."""
    s = compute_pattern_stats(per_form, pattern)
    return {
        "count": s["count"],
        "total": s["total"],
        "prob": s["prob"],
    }


def fisher_exact_test(row: Dict, corpus_a: str, corpus_b: str) -> Dict:
    """Run Fisher exact test for a pattern between two corpora.

    Contingency table:
        [[count_a, count_b],
         [total_a - count_a, total_b - count_b]]
    """
    a = row[f"count_{corpus_a}"]
    b = row[f"count_{corpus_b}"]
    c = row[f"total_{corpus_a}"] - a
    d = row[f"total_{corpus_b}"] - b

    if a + b + c + d == 0:
        return {"p_value": 1.0, "odds_ratio": 1.0, "significant": False}

    odds_ratio, p_value = fisher_exact([[a, b], [c, d]], alternative="two-sided")
    return {
        "p_value": p_value,
        "odds_ratio": odds_ratio if np.isfinite(odds_ratio) else float("inf"),
        "significant": p_value < 0.05,
    }


def _row_from_pattern(
    pattern: Dict,
    n: int,
    opt_filter: str,
    stats: Dict[str, Dict],
) -> Dict:
    """Build a row dict from pattern metadata and per-corpus stats."""
    row = {
        "pattern": pattern["name"],
        "base_pattern": pattern["name"].split(" (")[0],
        "n": n,
        "opt_filter": opt_filter,
        "form": pattern["form"],
        "expected": pattern["expected"],
        "desc": pattern["desc"],
    }
    for corpus_name in ["expert", "llvm", "apple", "gcc"]:
        s = stats.get(corpus_name, {"count": 0, "total": 0, "prob": 0.0})
        row[f"count_{corpus_name}"] = s["count"]
        row[f"total_{corpus_name}"] = s["total"]
        row[f"P_{corpus_name}"] = s["prob"]
    return row


def _analyze_corpus_set(
    corpora: Dict[str, Dict],
    n: int,
    config: Dict,
    opt_filter: Optional[str] = None,
) -> List[Dict]:
    """Compute rows for one n-gram config across a set of corpora."""
    center_idx = config["center_idx"]
    per_form_raw = {
        name: extract_ngrams_by_center(data, n, center_idx, opt_filter)
        for name, data in corpora.items()
    }

    rows = []
    for pat in config["patterns"]:
        stats = {
            name: compute_pattern_stats(pf, pat)
            for name, pf in per_form_raw.items()
        }
        rows.append(
            _row_from_pattern(pat, n, opt_filter or "all", stats)
        )
    return rows


def add_fisher_tests(rows: List[Dict]) -> List[Dict]:
    """Add Fisher exact tests: expert vs each compiler and expert vs combined."""
    compilers = ["llvm", "apple", "gcc"]

    for row in rows:
        # Combined compiler counts
        row["count_compiler"] = sum(row[f"count_{c}"] for c in compilers)
        row["total_compiler"] = sum(row[f"total_{c}"] for c in compilers)
        row["P_compiler"] = (
            row["count_compiler"] / row["total_compiler"]
            if row["total_compiler"] > 0
            else 0.0
        )

        # Expert vs combined compiler
        ft = fisher_exact_test(row, "expert", "compiler")
        row["fisher_p_combined"] = ft["p_value"]
        row["odds_ratio_combined"] = ft["odds_ratio"]
        row["sig_combined"] = ft["significant"]

        # Expert vs each compiler
        for compiler in compilers:
            ft = fisher_exact_test(row, "expert", compiler)
            row[f"fisher_p_{compiler}"] = ft["p_value"]
            row[f"odds_ratio_{compiler}"] = ft["odds_ratio"]
            row[f"sig_{compiler}"] = ft["significant"]

        # Direction check against combined compiler
        p_expert = row["P_expert"]
        p_compiler = row["P_compiler"]
        direction_match = True
        if row["total_compiler"] > 0 and row["sig_combined"]:
            if row["expected"] == "expert_higher" and p_expert < p_compiler:
                direction_match = False
            elif row["expected"] == "compiler_higher" and p_expert > p_compiler:
                direction_match = False
        row["direction_match"] = direction_match

    return rows


def build_summary_rows(corpora: Dict[str, Dict]) -> List[Dict]:
    """Build the main n=3 summary rows."""
    rows = _analyze_corpus_set(corpora, 3, NGRAM_CONFIGS[3])
    return add_fisher_tests(rows)


def build_multiscale_rows(corpora: Dict[str, Dict]) -> List[Dict]:
    """Build multiscale rows for n=3/9/11 across all optimization levels.

    For opt_filter="all", rows contain aggregate data for all corpora.
    For opt_filter=opt_level, the expert column is the aggregate expert
    reference, and each compiler column is restricted to that optimization
    level.
    """
    all_rows = []

    # Aggregate rows
    for n in [3, 9, 11]:
        rows = _analyze_corpus_set(corpora, n, NGRAM_CONFIGS[n])
        all_rows.extend(rows)

    # Expert reference rows for merging into per-opt rows
    expert_ref = {
        n: {r["pattern"]: r for r in _analyze_corpus_set(
            {"expert": corpora["expert"]}, n, NGRAM_CONFIGS[n]
        )}
        for n in [3, 9, 11]
    }

    # Per-optimization-level rows
    compiler_corpora = load_compiler_by_opt()
    for opt in OPT_ORDER:
        for n in [3, 9, 11]:
            config = NGRAM_CONFIGS[n]
            for pat in config["patterns"]:
                pattern_name = pat["name"]
                ref_row = expert_ref[n][pattern_name]
                stats = {
                    "expert": {
                        "count": ref_row["count_expert"],
                        "total": ref_row["total_expert"],
                        "prob": ref_row["P_expert"],
                    }
                }
                for compiler in ["llvm", "apple", "gcc"]:
                    per_form = extract_ngrams_by_center(
                        compiler_corpora[compiler][opt],
                        n,
                        config["center_idx"],
                        opt_filter=f"_{opt}",
                    )
                    stats[compiler] = compute_pattern_stats(per_form, pat)
                all_rows.append(_row_from_pattern(pat, n, opt, stats))

    return add_fisher_tests(all_rows)


def build_convergence_rows(corpora: Dict[str, Dict]) -> List[Dict]:
    """Build rows for optimization-level convergence curves.

    For each pattern and compiler, produce one row per optimization level
    containing P(pattern|form). Expert is included as a constant reference.
    """
    compiler_corpora = load_compiler_by_opt()
    rows = []

    for n in [3, 9, 11]:
        expert_rows = _analyze_corpus_set(
            {"expert": corpora["expert"]}, n, NGRAM_CONFIGS[n]
        )
        expert_map = {r["pattern"]: r for r in expert_rows}
        config = NGRAM_CONFIGS[n]

        for compiler in ["llvm", "apple", "gcc"]:
            for opt in OPT_ORDER:
                per_form = extract_ngrams_by_center(
                    compiler_corpora[compiler][opt],
                    n,
                    config["center_idx"],
                    opt_filter=f"_{opt}",
                )
                for pat in config["patterns"]:
                    stats = compute_pattern_stats(per_form, pat)
                    expert_ref = expert_map[pat["name"]]
                    rows.append({
                        "pattern": pat["name"],
                        "base_pattern": pat["name"].split(" (")[0],
                        "n": n,
                        "opt_level": opt,
                        "corpus": compiler,
                        "P": stats["prob"],
                        "count": stats["count"],
                        "total": stats["total"],
                        "P_expert": expert_ref["P_expert"],
                        "count_expert": expert_ref["count_expert"],
                        "total_expert": expert_ref["total_expert"],
                    })

    return rows


def write_csv(rows: List[Dict], path: Path, fieldnames: List[str]) -> None:
    """Write rows to CSV, handling tuple-to-string conversion."""
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames, extrasaction="ignore")
        writer.writeheader()
        for row in rows:
            clean = {}
            for k, v in row.items():
                if isinstance(v, tuple):
                    clean[k] = " → ".join(str(x) for x in v)
                else:
                    clean[k] = v
            writer.writerow(clean)


def run_all(output_dir: Optional[Path] = None) -> Dict[str, Path]:
    """Run the full analysis and write all CSV outputs.

    Returns
    -------
    {output_name: output_path}
    """
    if output_dir is None:
        from .config import OUTPUT_DIR

        output_dir = OUTPUT_DIR

    corpora = load_corpora()

    # Main summary (n=3)
    summary_rows = build_summary_rows(corpora)
    summary_path = output_dir / "form_function_summary.csv"
    write_csv(
        summary_rows,
        summary_path,
        [
            "pattern", "base_pattern", "n", "opt_filter", "form", "expected", "desc",
            "P_expert", "P_llvm", "P_apple", "P_gcc", "P_compiler",
            "count_expert", "total_expert",
            "count_llvm", "total_llvm",
            "count_apple", "total_apple",
            "count_gcc", "total_gcc",
            "count_compiler", "total_compiler",
            "fisher_p_combined", "odds_ratio_combined", "sig_combined",
            "fisher_p_llvm", "odds_ratio_llvm", "sig_llvm",
            "fisher_p_apple", "odds_ratio_apple", "sig_apple",
            "fisher_p_gcc", "odds_ratio_gcc", "sig_gcc",
            "direction_match",
        ],
    )

    # Multiscale summary (n=3/9/11, all + per-opt)
    multiscale_rows = build_multiscale_rows(corpora)
    multiscale_path = output_dir / "multiscale_summary.csv"
    write_csv(
        multiscale_rows,
        multiscale_path,
        [
            "pattern", "base_pattern", "n", "opt_filter", "form", "expected", "desc",
            "P_expert", "P_llvm", "P_apple", "P_gcc", "P_compiler",
            "count_expert", "total_expert",
            "count_llvm", "total_llvm",
            "count_apple", "total_apple",
            "count_gcc", "total_gcc",
            "count_compiler", "total_compiler",
            "fisher_p_combined", "odds_ratio_combined", "sig_combined",
            "fisher_p_llvm", "sig_llvm",
            "fisher_p_apple", "sig_apple",
            "fisher_p_gcc", "sig_gcc",
            "direction_match",
        ],
    )

    # Convergence summary
    convergence_rows = build_convergence_rows(corpora)
    convergence_path = output_dir / "convergence_summary.csv"
    write_csv(
        convergence_rows,
        convergence_path,
        [
            "pattern", "base_pattern", "n", "opt_level", "corpus",
            "P", "count", "total",
            "P_expert", "count_expert", "total_expert",
        ],
    )

    return {
        "summary": summary_path,
        "multiscale": multiscale_path,
        "convergence": convergence_path,
    }


if __name__ == "__main__":
    paths = run_all()
    for name, path in paths.items():
        print(f"Wrote {path}")
