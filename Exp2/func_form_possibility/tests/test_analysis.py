"""Tests for analysis invariants."""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent.parent.parent))

from Exp2.func_form_possibility.analysis import (
    build_convergence_rows,
    build_multiscale_rows,
    build_summary_rows,
    extract_ngrams_by_center,
    load_corpora,
)
from Exp2.func_form_possibility.data_io import load_compiler_by_opt, split_by_opt_level
from Exp2.func_form_possibility.patterns import NGRAM_CONFIGS


def test_probabilities_in_range():
    corpora = load_corpora()
    rows = build_summary_rows(corpora)
    for row in rows:
        for corpus in ["expert", "llvm", "apple", "gcc"]:
            p = row[f"P_{corpus}"]
            assert 0.0 <= p <= 1.0
            count = row[f"count_{corpus}"]
            total = row[f"total_{corpus}"]
            assert count <= total


def test_counts_consistent():
    corpora = load_corpora()
    rows = build_summary_rows(corpora)
    for row in rows:
        for corpus in ["expert", "llvm", "apple", "gcc"]:
            count = row[f"count_{corpus}"]
            total = row[f"total_{corpus}"]
            if total == 0:
                assert count == 0
            else:
                expected_p = count / total
                assert abs(row[f"P_{corpus}"] - expected_p) < 1e-12


def test_opt_split_sums_to_total():
    corpora = load_corpora()
    for compiler in ["llvm", "apple", "gcc"]:
        split = split_by_opt_level(corpora[compiler])
        total_split = sum(len(v) for k, v in split.items() if k != "__unmatched__")
        assert total_split == len(corpora[compiler])


def test_multiscale_has_all_n():
    corpora = load_corpora()
    rows = build_multiscale_rows(corpora)
    ns = {int(r["n"]) for r in rows if r["opt_filter"] == "all"}
    assert ns == {3, 9, 11}


def test_convergence_has_all_opts():
    corpora = load_corpora()
    rows = build_convergence_rows(corpora)
    opts = {r["opt_level"] for r in rows}
    from Exp2.func_form_possibility.config import OPT_ORDER
    assert opts == set(OPT_ORDER)


def test_extract_ngrams_counts():
    corpora = load_corpora()
    per_form = extract_ngrams_by_center(corpora["expert"], 3, 1)
    total_ngrams = sum(sum(c.values()) for c in per_form.values())
    # Sanity: expert corpus should have thousands of 3-grams
    assert total_ngrams > 10000
